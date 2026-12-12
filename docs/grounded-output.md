# Grounded prompt output

**Template:** NovaHome Warranty Grounded (Flex, Prompt Builder)

## Prompt (resolved)

```
You are a NovaHome support assistant. Answer ONLY using the policy text below.
If the answer is not in the policy, say you don't know.

POLICY:
NovaHome products carry a 12-month limited warranty from the purchase date.
The warranty covers manufacturing defects only. Accidental damage, water damage
and unauthorized repairs are not covered. To claim, the customer must provide
the order number and registered email. Approved claims are repaired or replaced
within 10 business days. Extended warranty (24 months) can be bought within
30 days of purchase.

QUESTION:
What is NovaHome's warranty policy?
```

## Generated response

> NovaHome products carry a 12-month limited warranty from the purchase date. The warranty covers manufacturing defects only. Accidental damage, water damage, and unauthorized repairs are excluded.
>
> To submit a claim, you must provide the order number and registered email. Approved claims will be repaired or replaced within 10 business days. An extended 24-month warranty may be purchased within 30 days of purchase.

## Performance

- Response time: 2.97 s
- Total tokens: 590

## Ungrounded vs grounded

| | Ungrounded | Grounded |
|---|---|---|
| Source of truth | None | Policy text in the prompt |
| Answer | "I do not have specific information..." | Full policy: 12 months, defects only, claim needs order number and email, 10 business days, 24-month extension |
| Useful to the customer | No | Yes |
| Traceable | n/a | Every statement matches the policy text |

Grounding turns an unhelpful answer into an accurate one without changing the model. In the agent, the policy text will come from Knowledge, Data 360 or a retriever instead of being pasted by hand.

See also [ungrounded-output.md](ungrounded-output.md).

Screenshot: [screenshots/d02-prompt-grounded.png](screenshots/d02-prompt-grounded.png)
