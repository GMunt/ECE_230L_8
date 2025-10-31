# Sequential Circuits: Latches

In this lab, you learned about the basic building block of sequential circuits: the latch.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

###  Why can we not just use structural Verilog to implement latches? 
Structural Verilog is not able to implement a loop, we needed to use always logic in order to act as a loop.

### What is the meaning of always @(*) in a sensitivity block?
Always @(*) is a synthesis tool to automatically include every signal used as an input within the always block.

### What importance is memory to digital circuits? 
Memory is very important for digital circuits because it allows for sequential logic, allowing a circuit to store a previous value and for its output to depend not just on the present input,but also on the history of past inputs
