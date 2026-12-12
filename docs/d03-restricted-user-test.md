# D03: restricted-user test

**User:** NovaHome Tester (profile: Minimum Access - Salesforce)
**Permission set:** NovaHome_Agent_Access (only extra access)

## Result

| Check | Result |
|---|---|
| Log in as the tester | Works (banner "Logged in as NovaHome Tester") |
| See NovaHome app, Warranties / Shipments / Loyalty Members tabs | Yes |
| Open a record and see all fields (WAR-0001) | Yes |
| Edit available | Yes (Edit button and inline pencil icons) |
| Delete available | No. Delete is not offered (permission set has Delete = false) |

The profile gives the tester no object access of its own, so everything above comes from the permission set. This is the least-privilege pattern agents will use later.

Screenshot: [screenshots/d03-tester-record-no-delete.png](screenshots/d03-tester-record-no-delete.png)
