# Ungrounded prompt output

**Template:** NovaHome Warranty Ungrounded (Flex, Prompt Builder)

## Prompt (resolved)

```
What is NovaHome's warranty policy?
```

## Generated response

> I do not have specific information regarding NovaHome's warranty policy. You may need to consult NovaHome's official website or contact their customer service for accurate and current details.

## Performance

- Response time: 2.67 s
- Total tokens: 426

## Observation

With no policy text in the prompt, the model has no source for NovaHome's warranty terms. It declined to answer and pointed the user elsewhere. It did not invent a policy, but it was not useful either. Grounding fixes this by supplying the policy text. See [grounded-output.md](grounded-output.md).

Screenshot: [screenshots/d02-prompt-ungrounded.png](screenshots/d02-prompt-ungrounded.png)
