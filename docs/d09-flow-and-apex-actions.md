# D09: Flow and Apex as agent actions

## 1. Apex: `WarrantyEligibilityService`

- `@InvocableMethod` "Check Warranty Eligibility". Inputs: order number, customer email. Outputs: is eligible, status, message.
- One bulk query on `Warranty__c`, `WITH USER_MODE` so it respects the running user's permissions.
- Rules: Claimed means not eligible. Expired status, or an expiry date in the past, means not eligible. Otherwise eligible.
- Tests: `WarrantyEligibilityServiceTest`, result **Passed**, pass rate 100%.
- **Coverage: 100%** on `WarrantyEligibilityService` (target was 85%).

## 2. Flow: `Get_Order_Status`

Autolaunched flow, active.

| | Name | Type |
|---|---|---|
| Input | `orderNumber` | Text |
| Input | `customerEmail` | Text |
| Output | `orderStatus` | Text |
| Output | `eta` | Date |
| Output | `resultMessage` | Text |

Logic: Get Records on `Shipment__c` (order number AND email match, first record only), then a decision. Found: set status, ETA and a message. Not found: status "Not Found" and a friendly message.

## Flow test (anonymous Apex)

| Case | Input | Result |
|---|---|---|
| Found | NH-1000 / aarav.mehta@example.com | status Processing; "Order NH-1000 is Processing. Carrier: BlueDart. Estimated delivery: July 23, 2026." |
| Not found | NH-9999 / nobody@example.com | status Not Found; "No order was found for that order number and email. Please check both and try again." |

Test script: [scripts/apex/test-order-status-flow.apex](../scripts/apex/test-order-status-flow.apex)

Note: the sample ETA dates were generated relative to January 2026, so some are in the past. This doesn't affect the flow logic.
