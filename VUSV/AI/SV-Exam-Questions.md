# SystemVerilog Verification Exam Questions
## Comprehensive Question Bank - 50+ Questions

---

## FORK-JOIN (Questions 1-8)

### 1. Fork-Join Basics
**Q1:** What is the main difference between `fork-join`, `fork-join_any`, and `fork-join_none`?

**Q2:** In a `fork-join` construct, at what point does the execution proceed to the statements after the `join`?

**Q3:** Write the simulator output for the following code and explain:
```systemverilog
module fork_join_test;
initial begin
  fork
    begin #5; $display($time, "\tProcess-1"); end
    begin #10; $display($time, "\tProcess-2"); end
  join
  $display($time, "\tAfter Join");
end
endmodule
```

**Q4:** What is the behavior of `fork-join_any`? When does it unblock?

**Q5:** Explain the difference between blocking and non-blocking behavior of fork constructs. Which variant is non-blocking?

**Q6:** In `fork-join_none`, if a process spawned inside the fork block takes 100ns to complete, but the main process exits the fork-join_none block in 5ns, what happens to the spawned process?

**Q7:** How would you use `fork-join_any` to implement a timeout mechanism?

**Q8:** Write code showing how to use `disable fork` to terminate all processes spawned within a fork block.

---

## RANDOMIZATION AND CONSTRAINTS (Questions 9-24)

### 9. Basic Randomization
**Q9:** What is the purpose of declaring a variable with `rand` keyword in a class?

**Q10:** What does the `randomize()` method return, and what does each return value indicate?

**Q11:** Explain the difference between `rand` and `randc` keywords. When would you use `randc`?

### 12. Constraint Basics
**Q12:** What is a constraint block? How is it different from inline constraints?

**Q13:** Write a constraint to ensure that an 8-bit variable `addr` is always between 10 and 50.

**Q14:** Can a constraint block have multiple conditions? Write an example with two constraints on the same variable.

### 15. Inside Operator and Ranges
**Q15:** Write a constraint using the `inside` operator to limit values of `data` to {5, 10, 15, 20} and ranges [50:100].

**Q16:** What is the purpose of using `!(inside {range})` in a constraint?

**Q17:** Can you use dynamic values (other variables) within the `inside` operator? Give an example.

### 18. Distribution and Weighted Randomization
**Q18:** Explain the difference between `:=` and `:/` operators in weighted distribution constraints.

**Q19:** Write a constraint using `dist` to make a 4-bit variable get value 5 with 80% probability and values 10-15 with 20% probability.

**Q20:** In weighted distribution, if value X has weight 10 and value Y has weight 20, what is the probability of X being selected?

### 21. Conditional Constraints
**Q21:** Write an implication constraint: if `mode == READ`, then `addr` should be less than 256; otherwise, `addr` can be any value.

**Q22:** Rewrite the implication constraint from Q21 using an if-else construct within the constraint block.

**Q23:** What is the advantage of using soft constraints? Provide a practical scenario.

**Q24:** Explain what happens when there is a conflict between a class constraint and an inline constraint (without using soft constraints).

---

## CONSTRAINT ADVANCED TOPICS (Questions 25-32)

### 25. Disable and Control
**Q25:** How do you disable randomization for a specific variable using `rand_mode()`?

**Q26:** What is the purpose of `constraint_mode()`? How is it different from `rand_mode()`?

**Q27:** Write code to disable a specific constraint block named `addr_range` and then randomize an object.

### 28. Pre and Post Randomization
**Q28:** What are `pre_randomize()` and `post_randomize()` callback functions used for?

**Q29:** How would you use `pre_randomize()` to control which variables are randomized based on previous randomization values?

### 30. Unique Constraints
**Q30:** What does a `unique` constraint do? Can it be applied to arrays and variables?

**Q31:** Write a constraint to generate unique values for variables `a`, `b`, and `c`, each 4-bit wide.

### 32. Solve Before and Bidirectional Constraints
**Q32:** What is the purpose of `solve-before` constraint? Write an example showing when it is necessary.

---

## COVERAGE AND REGRESSION (Questions 33-40)

### 33. Coverage Fundamentals
**Q33:** What is the difference between code coverage and functional coverage?

**Q34:** Name four types of code coverage metrics that a simulator can extract.

**Q35:** Define functional coverage and explain its importance in verification.

### 36. Covergroups and Coverage Points
**Q36:** What is a covergroup? Where can it be declared?

**Q37:** Write the syntax for declaring a simple covergroup with one coverage point that samples an 8-bit variable `data`.

**Q38:** Explain the difference between automatic bins and explicit bins in a coverage point.

### 39. Bin Declaration
**Q39:** Write code to create explicit bins for an address signal:
- Bin `b1` for values {0, 5, 10}
- Bin `b2` for range [20:30]
- Bin `b3` for remaining values (default)

**Q40:** What are `ignore_bins` and `illegal_bins`? How do they differ?

---

## COVERAGE ADVANCED TOPICS (Questions 41-45)

### 41. Coverage Options and Transitions
**Q41:** Explain how to define transition coverage between values. Write a bin transition example: 10 -> 20 -> 30.

**Q42:** What are coverage options? Name at least three common coverage options and their purposes.

**Q43:** How do you trigger coverage sampling? Explain the difference between event-based and call-based sampling.

### 44. Cross Coverage
**Q44:** What is cross coverage? When would you use it instead of individual coverage points?

**Q45:** Write a cross coverage definition combining two coverage points: `write_op` (0 or 1) and `addr_range` (0-255 address).

---

## SEMAPHORE (Questions 46-50)

### 46. Semaphore Basics
**Q46:** What is a semaphore? What is the analogy of "keys" and "bucket" in semaphore?

**Q47:** How do you create a semaphore with 3 keys? Write the syntax.

### 48. Semaphore Methods
**Q48:** Explain the difference between `get()` and `try_get()` methods of a semaphore. Which one is blocking?

**Q49:** Two processes are trying to access a shared resource. Write code using semaphore to ensure mutual exclusion (only one process can access at a time).

**Q50:** What happens if a process calls `get(5)` on a semaphore that currently has only 3 keys available? Can this be made non-blocking?

---

## MAILBOX (Questions 51-57)

### 51. Mailbox Fundamentals
**Q51:** What is a mailbox? How is it different from a semaphore?

**Q52:** Explain the difference between bounded and unbounded mailboxes.

**Q53:** What is a generic (type-less) mailbox vs. a parameterized mailbox?

### 54. Mailbox Methods
**Q54:** Write the syntax to create: (a) an unbounded mailbox, (b) a bounded mailbox with size 10.

**Q55:** Explain the `put()`, `get()`, and `try_put()` methods. Which ones are blocking by default?

**Q56:** Write code showing communication between a generator and driver using a mailbox.

**Q57:** What does `num()` method of mailbox return? How can it be used?

---

## EVENT AND SYNCHRONIZATION (Questions 58-65)

### 58. Event Basics
**Q58:** What is an event in SystemVerilog? How is it different from a Verilog event?

**Q59:** How do you trigger an event using the `->` operator?

**Q60:** What is the difference between `->` (blocking) and `->>` (non-blocking) event triggering?

### 61. Waiting for Events
**Q61:** Write code to wait for an event using the `@` operator with `triggered` property.

**Q62:** Explain why using `wait(event.triggered)` is more reliable than `@(event.triggered)` in some scenarios.

**Q63:** What happens if a process waits for an event but the event is triggered before the wait statement executes?

### 64. Event Control Constructs
**Q64:** What does the `wait_order(a, b, c)` construct do? What happens if events trigger out of order?

**Q65:** Can events be passed as arguments to tasks and functions? What does it mean when an event is assigned to another event variable?

---

## INTERFACE (Questions 66-72)

### 66. Interface Basics
**Q66:** What is an interface in SystemVerilog? How does it simplify testbench architecture?

**Q67:** What signals can be declared within an interface?

**Q68:** Can tasks and functions be declared inside an interface?

### 69. Clocking Blocks
**Q69:** What is a clocking block? What parameters does it specify?

**Q70:** Explain the terms "clocking event," "clocking signal," and "clocking skew."

**Q71:** Write a clocking block with `posedge clk` event, input skew of 1ns, and output skew of 2ns.

### 72. Cycle Delay Operator
**Q72:** What is the `##` operator used for in clocking blocks? Write an example waiting for 5 clock cycles.

---

## MODPORT (Questions 73-80)

### 73. Modport Basics
**Q73:** What is a modport? Why are modports necessary in interface definitions?

**Q74:** How do modports provide access restrictions to interface signals?

**Q75:** What is the syntax for declaring a modport inside an interface?

### 76. Modport Usage
**Q76:** Can a modport contain input signals that a monitor module should not drive? Explain with an example.

**Q77:** Write an interface with two modports: one for a driver (outputs `addr` and `data`, input `ready`) and one for a monitor (inputs on all signals).

**Q78:** What compilation error occurs if you try to drive a signal declared as `input` in a modport?

### 79. Accessing Modports
**Q79:** How do you access a modport signal from a testbench module? Write the syntax.

**Q80:** Can you have multiple modports in a single interface? How are they used?

---

## VIRTUAL INTERFACE (Questions 81-85)

### 81. Virtual Interface Basics
**Q81:** Why is a virtual interface needed? Why can't interfaces be declared directly in classes?

**Q82:** What is the syntax for declaring a virtual interface variable?

### 83. Virtual Interface Usage
**Q83:** How do you connect a virtual interface variable to an actual interface instance?

**Q84:** Write code showing a class that uses a virtual interface to access interface signals through a modport.

**Q85:** Can a single virtual interface variable point to different interface instances at different times? Explain the implications.

---

## INTEGRATION & SCENARIO-BASED QUESTIONS (Questions 86-95)

### 86. Randomization with Callbacks
**Q86:** Design a transaction class where `post_randomize()` prints all randomized values with a timestamp.

**Q87:** Write pre_randomize() logic to ensure that if the `operation` is READ, then `data` randomization is disabled.

### 88. Coverage with Constraints
**Q88:** Create a covergroup that covers the transition of an `addr` signal from low values (0-10) to high values (240-255).

**Q89:** Write a constraint that generates addresses for a covergroup such that 70% of addresses fall in range [0:127] and 30% in range [128:255].

### 90. Semaphore with Multiple Processes
**Q90:** Design a scenario where 4 processes need to access a shared memory location, but only 2 can access simultaneously.

### 91. Mailbox-based Communication
**Q91:** Design a simple producer-consumer pattern where a generator produces packets and a driver consumes them via a mailbox.

**Q92:** How would you use a mailbox to send results from a monitor back to a scoreboard for comparison?

### 93. Event Synchronization
**Q93:** Write code showing two processes that must execute in a specific order using events (Process-1 must complete before Process-2 starts).

**Q94:** Design a testbench control mechanism where a test process signals completion to a monitor process using events.

### 95. Fork-Join with Synchronization
**Q95:** Combine fork-join with semaphores to ensure that parallel processes access a shared resource in a controlled manner. Explain the design.

---

## DESIGN PATTERN & VERIFICATION FLOW QUESTIONS (Questions 96-105)

### 96. Testbench Architecture
**Q96:** Describe the typical flow of a SystemVerilog testbench using generator, driver, monitor, and scoreboard.

**Q97:** Where would you place a covergroup in a typical testbench (monitor, driver, or separate)? Justify your answer.

**Q98:** Design a complete verification environment for a simple 8-bit adder using the concepts covered (randomization, coverage, mailbox, events).

### 99. Constraint Inheritance
**Q99:** Can constraints be inherited in a derived class? Write an example of constraint inheritance.

**Q100:** How would you override a parent class constraint in a derived class?

### 101. Advanced Coverage Scenarios
**Q101:** Write code to measure coverage for specific transactions (e.g., only coverage for READ operations).

**Q102:** How would you achieve 100% cross coverage for a 4-bit `addr` and a 2-bit `op_type`?

### 103. Error Scenarios and Soft Constraints
**Q103:** Design a test case generation strategy using soft constraints to handle both normal and error test scenarios.

**Q104:** How would you use randomization and constraints to generate edge cases (boundary values) for verification?

### 105. Verification Metrics and Analysis
**Q105:** What metrics would you track to ensure adequate verification coverage of a design? How would you use SystemVerilog features to measure them?

---

## ANSWER KEY INDICATORS (Conceptual Guidance)

| Question | Key Concepts | Expected Answer Length |
|----------|--------------|----------------------|
| Q1 | fork variants, blocking vs non-blocking, synchronization | Medium |
| Q2 | join semantics, process completion | Short |
| Q3 | simulation output prediction | Medium with code output |
| Q4 | fork-join_any behavior, earliest completion | Short |
| Q5 | blocking semantics, fork-join_none | Short |
| Q6 | process lifecycle, fork-join_none non-blocking | Short |
| Q7 | timeout implementation using fork constructs | Medium with code |
| Q8 | disable fork, process termination | Medium with code |
| Q9 | rand keyword, randomization scope | Short |
| Q10 | randomize() return values, success/failure | Short |
| Q11 | rand vs randc, cyclic randomization | Short |
| Q12 | constraint blocks, scope, inline constraints | Medium |
| Q13 | constraint syntax, range specification | Short with code |
| Q14 | multiple constraints, AND logic | Short with code |
| Q15 | inside operator, ranges, set values | Short with code |
| Q16 | negation of inside operator, exclusion | Short with code |
| Q17 | dynamic constraints, variable usage | Medium with code |
| Q18 | := vs :/ operators, probability calculation | Short |
| Q19 | weighted distribution, probability distribution | Short with code |
| Q20 | probability calculation from weights | Short |
| Q21-Q24 | conditional constraints, implication, soft constraints | Medium with code |
| Q25-Q27 | randomization control, constraint disabling | Medium with code |
| Q28-Q32 | advanced constraint techniques, callbacks | Medium |
| Q33-Q40 | coverage fundamentals, bins, transitions | Medium |
| Q41-Q45 | coverage options, cross coverage | Medium with code |
| Q46-Q50 | semaphore operations, mutual exclusion | Medium with code |
| Q51-Q57 | mailbox communication, bounded/unbounded | Medium with code |
| Q58-Q65 | event triggering, synchronization, ordering | Medium |
| Q66-Q72 | interface, modport, clocking blocks | Medium |
| Q73-Q85 | modport usage, virtual interfaces | Medium with code |
| Q86-Q105 | integration, scenarios, design patterns | Long |

---

## TIPS FOR EXAM PREPARATION

1. **Fork-Join:** Focus on the timing and synchronization semantics of each variant. Practice predicting simulator output.

2. **Randomization:** Master constraint syntax and understand the constraint solver behavior (bidirectional solving). Practice writing complex constraints combining multiple operators.

3. **Coverage:** Understand the difference between automatic and explicit bins. Practice cross coverage definitions. Know how to measure coverage metrics.

4. **Semaphore:** Think of it as a resource manager. Practice mutual exclusion and resource pooling scenarios.

5. **Mailbox:** Use it for process-to-process communication. Understand blocking vs. non-blocking operations.

6. **Event:** Master triggering and waiting semantics. Understand the timing implications of trigger-before-wait scenarios.

7. **Interface & Modport:** Remember that interfaces group signals, modports restrict access, and clocking blocks add timing semantics.

8. **Virtual Interface:** It's the bridge between static interfaces and dynamic classes. Practice passing virtual interfaces to classes and methods.

9. **Integration Questions:** Be ready to combine multiple concepts in a single verification scenario. Design patterns are important.

10. **Practical Coding:** Be prepared to write syntactically correct SystemVerilog code, not just explain concepts.

---

## RECOMMENDED STUDY ORDER

1. **Foundation:** Questions 1-8 (fork-join), 9-14 (basic randomization), 46-50 (semaphore basics)
2. **Core Concepts:** Questions 15-32 (constraints), 33-45 (coverage), 51-65 (mailbox, event)
3. **Advanced Topics:** Questions 66-85 (interface, modport, clocking blocks)
4. **Integration:** Questions 86-105 (combined scenarios, design patterns)

---

**Total Questions: 105**

Good luck with your exam! Focus on understanding concepts deeply rather than memorizing. Practice writing and simulating code whenever possible.
