# D07: Store Hours subagent + Flow action

Agent: NovaHome FAQ Agent, Version 3.

## What was built

| Piece | Detail |
|---|---|
| Flow | `Get_Store_Hours` (autolaunched, active). Optional input `dayOfWeek` (Text), output `storeHours` (Text). Source: [force-app/main/default/flows/Get_Store_Hours.flow-meta.xml](../force-app/main/default/flows/Get_Store_Hours.flow-meta.xml) |
| Subagent | `Store Hours`, instructed to always call the Get Store Hours action and never guess the hours |
| Action | `Get Store Hours` (Flow), output shown in conversation |

Note: the builder rejected an action with an empty inputs block, so the Flow was given one optional input (`dayOfWeek`).

## Test

Question: "What time do you open on Saturday?"

Trace:
1. Transition to Subagent: **Store Hours**
2. Reasoning: Store Hours
3. Action: **Get Store Hours**
4. Reasoning: Store Hours
5. Output Evaluation: GROUNDED

Reply: "NovaHome stores open at 9am and close at 7pm on Saturdays. Is there anything else you would like to know?"

The answer came from the Flow output, not from the model guessing.

Screenshot: [screenshots/d07-store-hours-trace.png](screenshots/d07-store-hours-trace.png)
