"""Run with python3 -B scripts/test_mastery_templates.py from the repository root."""
import json
import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

import mastery_templates as mt


class Templates(unittest.TestCase):
    def test_blank_copies(self):
        mt.generate(check=True)
        for number in range(13):
            docs, src = mt.paths(mt.ROOT, number)
            base = mt.ROOT / f"MyWork/Chapter{number:02}/MasteryTest"
            md = base.with_suffix(".md").read_text()
            lean = base.with_suffix(".lean").read_text()
            if not (docs / "test.md").exists():
                self.assertEqual((md, lean), mt.pending(number))
                continue
            plan = json.loads((mt.ROOT / f"scripts/mastery/Chapter{number:02}.json").read_text())
            self.assertEqual(re.findall(r"^\*\*Answer (\w+)\*\*$", md, re.M), plan["questions"])
            original = (docs / "test.md").read_text()
            for line in original.splitlines():
                if line and not line.startswith(("--8<--", "[Check the answer key]")):
                    self.assertIn(line, md)
            self.assertNotRegex(md + lean, r"(?i)TestSolution|test-solutions|\.Solutions\b")
            if plan["lean"]:
                module = ".".join(src.relative_to(mt.ROOT).parts) + ".Test"
                subprocess.run(["lake", "build", module], cwd=mt.ROOT, check=True,
                               stdout=subprocess.DEVNULL)
                result = subprocess.run(["lake", "env", "lean", str(base.with_suffix(".lean"))],
                                        cwd=mt.ROOT, capture_output=True, text=True)
                messages = result.stdout + result.stderr
                holes = re.findall(r"\?(todo_\w+)", lean)
                self.assertEqual(len(holes), sum(map(len, plan["lean"].values())))
                self.assertEqual(result.returncode, 1, messages)
                self.assertEqual(re.findall(r"^case (todo_\w+)$", messages, re.M), holes, messages)
                self.assertEqual(re.findall(r"error: (.*)", messages),
                                 ["don't know how to synthesize placeholder"] * len(holes), messages)

    def test_publish_and_preserve(self):
        with tempfile.TemporaryDirectory(dir=mt.ROOT) as tmp:
            root = Path(tmp)
            self.assertEqual(mt.generate(root), 26)
            self.assertEqual(mt.generate(root), 0)
            for path in ("docs/chapter-00/test.md", "Lean4Academy/Chapter00/Test.lean",
                         "scripts/mastery/Chapter00.json"):
                (root / path).parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(mt.ROOT / path, root / path)
            self.assertEqual(mt.generate(root, preserve=True), 2)
            student = root / "MyWork/Chapter00/MasteryTest.md"
            work = student.read_text() + "\nPersonal work\n"
            student.write_text(work)
            with self.assertRaises(ValueError):
                mt.generate(root)
            mt.generate(root, preserve=True)
            self.assertEqual(student.read_text(), work)
            page = root / "docs/chapter-00/test.md"
            page.write_text(page.read_text().replace("1. **Scope", "99. **Scope"))
            with self.assertRaisesRegex(ValueError, "question coverage"):
                mt.generate(root)


if __name__ == "__main__":
    unittest.main()
