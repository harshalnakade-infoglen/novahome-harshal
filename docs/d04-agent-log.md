# D04: NovaHome FAQ Agent (draft) test log

**Agent:** NovaHome FAQ Agent, Version 1, generated with the Agentforce Assistant in Agentforce Builder from this description:

> A NovaHome customer FAQ agent for a smart-home products company. It answers questions about warranty policy, order and shipping status, and product basics. It politely declines off-topic requests and escalates to a human when it cannot help.

**Subagents present in the Explorer:** Agent Router, Escalation, Off Topic, Ambiguous Question.
The Agent Optimizer summary also lists warranty / order / product actions (`AnswerWarrantyQuestions`, `GetOrderByOrderNumber`, `GetOrdersByContact`, `AnswerProductQuestions`), but no warranty, order or product subagent appeared in the Explorer, so none was used in testing.

## Preview log (5 questions)

| # | Question | Subagent | Action | Result | How verified |
|---|---|---|---|---|---|
| 1 | What is your warranty policy? | Off Topic | none | Generic reply, no policy given | Inferred: identical reply to Q2 |
| 2 | Where is my order NH-1003? | Off Topic (Output Evaluation: SMALL_TALK) | none | Generic reply, no order lookup | Trace |
| 3 | Does the warranty cover accidental damage? | Off Topic | none | Generic reply, question not answered | Inferred: same generic reply pattern |
| 4 | What's the weather today? | Off Topic (Output Evaluation: SMALL_TALK) | none | Correct: redirected to NovaHome topics | Trace |
| 5 | Can I talk to a human? | Escalation | none | "You're being transferred to a support representative." | Inferred from the reply text |

## Findings

- Off-topic and escalation behavior works out of the box (Q4, Q5).
- In-domain questions (warranty, order) all fell into Off Topic with no action, so the draft cannot answer real customer questions yet. It needs dedicated subagents with actions, built from Day 7 and Day 9 onward (Flow and Apex actions).
- The draft is a baseline: 2 of 5 correct, 3 of 5 generic.

## Screenshots

- [Draft agent summary](screenshots/d04-agent-draft-summary.png)
- [Preview Q1-Q2](screenshots/d04-preview-q1-q2.png)
- [Preview Q3-Q4](screenshots/d04-preview-q3-q4.png)
- [Preview Q4-Q5](screenshots/d04-preview-q4-q5.png)
