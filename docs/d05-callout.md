# D05: External Credential + Named Credential callout

## What was built

| Component | API name | Notes |
|---|---|---|
| External Credential | `JsonPlaceholder_EC` | Protocol: Custom, principal `NovaPrincipal` (public API, no secret needed) |
| Named Credential | `JsonPlaceholder_NC` | URL `https://jsonplaceholder.typicode.com`, linked to the external credential |
| Permission set | `NovaHome_Callout_Access` | Grants access to the `NovaPrincipal` principal; assigned to the admin user |

Note: External Credentials reject the `NoAuthentication` protocol, so `Custom` is used for a public API.

## Callout

[scripts/apex/callout-jsonplaceholder.apex](../scripts/apex/callout-jsonplaceholder.apex) calls `callout:JsonPlaceholder_NC/posts/1`.

## Result (anonymous Apex debug log)

```
STATUS: 200
ID: 1
TITLE: sunt aut facere repellat provident occaecati excepturi optio reprehenderit
```

The callout returned one record from the mock API.
