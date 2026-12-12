# NovaHome: 4-Layer Agentic Enterprise Stack

```
┌──────────────────────────────────────────────────────────────┐
│ 4. EXPERIENCE / CHANNELS                                     │
│    Enhanced Chat (Experience Cloud), Agent API, Slack, Voice │
├──────────────────────────────────────────────────────────────┤
│ 3. AGENTS                                                    │
│    Orchestrator → Service Agent, Sales Agent                 │
│    Subagents: Order Inquiry, Warranty, Escalation            │
│    Reasoning: Atlas engine + Agent Script (deterministic)    │
├──────────────────────────────────────────────────────────────┤
│ 2. ACTIONS & INTEGRATION                                     │
│    Flow, Apex (@InvocableMethod), Prompt Templates,          │
│    MuleSoft Inventory API (External Service), MCP tools      │
├──────────────────────────────────────────────────────────────┤
│ 1. DATA & TRUST FOUNDATION                                   │
│    CRM (Warranty__c, Loyalty_Member__c, Shipment__c)         │
│    Data 360: streams → DLO → DMO, identity resolution,       │
│    insights, data graphs, search indexes (RAG)               │
│    Einstein Trust Layer: masking, zero data retention        │
└──────────────────────────────────────────────────────────────┘
```

## Layer notes

| Layer | Role | NovaHome examples |
|-------|------|-------------------|
| 1. Data & Trust | Grounding data and safety controls | Warranty records, loyalty CSV, manuals indexed for RAG, PII masking |
| 2. Actions & Integration | What agents can do | Get Order Status flow, WarrantyEligibilityService, Check Inventory & ETA |
| 3. Agents | Reasoning, routing, guardrails | Service Agent v1, Sales Agent, orchestrator |
| 4. Experience | Where users meet the agent | Web chat on an Experience site, Agent API from Postman |

## Hallucination vs grounding

- **Ungrounded:** the LLM answers from training data and may invent a warranty policy.
- **Grounded:** the prompt includes NovaHome policy text (or retrieved chunks), so the answer is traceable to a source.
