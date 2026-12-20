"""Generate student copies from question pages and reviewed declaration signatures."""
import argparse
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
QUESTION = re.compile(r"^(?:([0-9]+)\. |## ([0-9]+[A-Z]) · )", re.M)
PENDING = "Pending publication of the official mastery test. No questions are available yet."


def paths(root, number):
    if number == 0:
        return root / "docs/chapter-00", root / "Lean4Academy/Chapter00"
    part = 1 + sum(number > end for end in (4, 7, 10))
    return (root / f"docs/part-{part:02}/chapter-{number:02}",
            root / f"Lean4Academy/Part{part:02}/Chapter{number:02}")


def pending(number):
    return (f"# Chapter {number:02} · Mastery test\n\n{PENDING}\n",
            f"-- Chapter {number:02} · Mastery test\n-- {PENDING}\n")


def split_questions(text):
    matches = list(QUESTION.finditer(text))
    if not matches:
        raise ValueError("Missing numbered questions")
    items = []
    for i, match in enumerate(matches):
        end = matches[i + 1].start() if i + 1 < len(matches) else len(text)
        items.append((match[1] or match[2], text[match.start():end].rstrip()))
    return text[:matches[0].start()].rstrip(), items


def render(root, number):
    docs, src = paths(root, number)
    chapter = f"Chapter{number:02}"
    test, target = docs / "test.md", src / "Test.lean"
    spec = root / "scripts/mastery" / (chapter + ".json")
    if not test.exists():
        if target.exists() or spec.exists():
            raise ValueError(f"{chapter}: missing official test.md")
        return pending(number)

    plan = json.loads(spec.read_text(encoding="utf-8"))
    text = test.read_text(encoding="utf-8").rstrip()
    footer = "[Check the answer key](test-solutions.md) · [Chapter overview](index.md)"
    text = text.removesuffix(footer).rstrip()
    questions, marker, instructions = text.partition("## Formal targets")
    intro, items = split_questions(questions)
    ids = [key for key, _ in items]
    formal = plan["lean"]
    if ids != plan["questions"] or len(set(ids)) != len(ids) or not formal.keys() <= set(ids):
        raise ValueError(f"{chapter}: review question coverage {ids}")
    if bool(formal) != target.exists() or bool(marker) != bool(formal):
        raise ValueError(f"{chapter}: inconsistent formal targets")
    md = [intro]
    lean = [f"-- Chapter {number:02} · Mastery test"]
    if formal:
        snippet = f'--8<-- "{src.relative_to(root / "Lean4Academy")}/Test.lean"'
        if instructions.count(snippet) != 1:
            raise ValueError(f"{chapter}: expected the Test.lean snippet")
        instructions = instructions.replace(snippet, target.read_text(encoding="utf-8").rstrip())
        lean.extend([f'import {str(target.relative_to(root).with_suffix("")).replace("/", ".")}',
                     "open " + " ".join(plan["open"]), f"namespace MyWork.{chapter}"])
    else:
        lean.append("-- This test has written questions only.")
    for key, prompt in items:
        md.extend([prompt, f"**Answer {key}**\n\n<!-- Write your answer here. -->",
                   "**Derivation and explanation**\n\n<!-- Show your reasoning here. -->", "---"])
        if key in formal:
            if not formal[key]:
                raise ValueError(f"{chapter}: no declarations for {key}")
            lean.append("/-\n" + prompt + "\n-/")
            for signature in formal[key]:
                decl = re.fullmatch(r"(?:def|theorem) (\w+)(?: \(\w+ : [\w →]+\))* : ([^\n]+)", signature)
                if not decl or ":=" in signature:
                    raise ValueError(f"{chapter}: expected a bare signature")
                lean.append(f"-- TODO {key}\n{signature} := ?todo_{decl[1]}")
    if formal:
        md.append(marker + instructions.rstrip())
        lean.append(f"end MyWork.{chapter}")
    result = tuple("\n\n".join(lines) + "\n" for lines in (md, lean))
    if re.search(r'(?i)test-solutions|testsolution|\.solutions\b|--8<--|^#+ (?:solutions|answer key)',
                 "".join(result), re.M):
        raise ValueError(f"{chapter}: unexpected solution reference or snippet")
    return result


def generate(root=ROOT, check=False, preserve=False):
    writes, conflicts = [], []
    for number in range(13):
        pair = render(root, number)
        for ext, content, blank in zip(("md", "lean"), pair, pending(number)):
            path = root / f"MyWork/Chapter{number:02}/MasteryTest.{ext}"
            if path.is_symlink() or not path.resolve().is_relative_to(root.resolve()):
                raise ValueError(f"Unsafe output path: {path}")
            old = path.read_text(encoding="utf-8") if path.exists() else None
            if old == content:
                continue
            if preserve and old not in (None, blank):
                continue
            if check or old not in (None, blank):
                conflicts.append(str(path.relative_to(root)))
            else:
                writes.append((path, content))
    if conflicts:
        raise ValueError("No files changed. Review missing or edited templates: " + ", ".join(conflicts))
    for path, content in writes:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding="utf-8")
    return len(writes)


def on_pre_build(config):
    # Student answers must not prevent readers from building the book.
    generate(preserve=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Compare blank templates without writing")
    print(f"{generate(check=parser.parse_args().check)} files written")
