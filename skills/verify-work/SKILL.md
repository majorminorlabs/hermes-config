---
name: verify-work
description: Check a completed change against the requested outcome before reporting success.
---

1. Write down what the user should be able to observe after the change.
2. Pick a small, reversible test through the same interface. Use a fixture
   if the real action would send, publish, spend money, or modify live data.
3. Inspect the output. For a bug fix, check the original failure case and
   one neighboring case that should still work.
4. Report what passed, what failed, and what remains untested. Identify any
   simulated step so the reader knows where the evidence ends.
