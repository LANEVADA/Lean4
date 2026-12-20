-- Chapter 02 · Mastery test

import Lean4Academy.Part01.Chapter02.Test

open Lean4Academy.Part01.Chapter02.Assessment

namespace MyWork.Chapter02

/-
3. **Intermediate · Dependent functions.** Build an initial selector returning false at the switch and zero at the meter. Derive its Π-type from the two cases, implement `initial` and prove `initialSpec initial`. State the type and value of its meter call.
-/

-- TODO 3
def initial (c : Channel) : Reading c := ?todo_initial

-- TODO 3
theorem initialOK : initialSpec initial := ?todo_initialOK

/-
4. **Intermediate · Dependent sums.** Given an arbitrary selector and a channel, derive the typing judgment for a stored packet containing that channel and its selected reading. Implement `save` and prove `storeSpec save`. Explain why replacing the payload with zero at every channel would fail.
-/

-- TODO 4
def save (f : Selector) (c : Channel) : Sigma Reading := ?todo_save

-- TODO 4
theorem saveOK : storeSpec save := ?todo_saveOK

/-
8. **Advanced · Inference.** Implement `fetch` so that its result type follows the given packet. Prove `fetchSpec fetch`. Derive the result type for the packet containing the switch and true. State the constraint on the second component when checking the pair against the expected sum type. Explain whether changing the first component to the meter while keeping true is valid.
-/

-- TODO 8
def fetch (p : Sigma Reading) : Reading p.1 := ?todo_fetch

-- TODO 8
theorem fetchOK : fetchSpec fetch := ?todo_fetchOK

end MyWork.Chapter02
