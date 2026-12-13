# D08: Agentforce Builder, Script view, versions

## Change made

Edited in **Script view** (Version 4, copied from Version 3): added one line to the `Store_Hours` subagent's `reasoning.instructions`:

```
Always end your answer by saying that holiday hours may differ.
```

Checked in **Canvas view**: the new sentence appears under *Reasoning Instructions* for the Store Hours subagent.

## Version comparison

Question: "What time do you open on Saturday?"

| Version | Reply |
|---|---|
| Version 3 | "NovaHome stores open at 9am and close at 7pm on Saturdays. Is there anything else you would like to know?" |
| Version 4 | "NovaHome stores open at 9am and close at 7pm on Saturdays. Please note that holiday hours may differ. Is there anything else I can help you with?" |

**Difference:** Version 4 adds a holiday-hours warning to every Store Hours answer, from one added instruction line.

Both versions route the same way: Store Hours subagent, then the Get Store Hours action, Output Evaluation GROUNDED.

## Screenshots

- [Script view](screenshots/d08-script-view.png)
- [Canvas view](screenshots/d08-canvas-view.png)
- [Version 4 preview and trace](screenshots/d08-v4-preview.png)
- Version 3 reply: [d07-store-hours-trace.png](screenshots/d07-store-hours-trace.png)
