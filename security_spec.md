# Security Specification for StockFolio

## Data Invariants
1. A transaction cannot be created by a user they don't own.
2. `walletBalance` must be a positive number (at least during initial creation, though users can go below if logic allows, usually we want it non-negative).
3. `shares` in a holding must be positive.
4. Users can only read/write their own data in `/users/{userId}/**`.
5. Document IDs must be valid (max 128 chars, specific regex).

## The Dirty Dozen Payloads (Targeting Rejection)

1. **Identity Spoofing**: Attempt to create a transaction in another user's subcollection.
2. **Resource Poisoning**: Create an alert with 1MB long junk document ID.
3. **State Shortcutting**: Manually set an alert to 'TRIGGERED' without the price actually meeting criteria (logic-wise rules might not know price, but we should restrict status field updates to owners).
4. **Email Spoofing**: Access user data with an unverified email (if we enforce verification).
5. **PII Leak**: Fetch another user's profile which contains their private wallet balance.
6. **Shadow Update**: Add a `isVerified: true` field to the User profile that doesn't exist in schema.
7. **Negative Balance**: Attempt to set `walletBalance` to a negative number if we forbid it.
8. **Orphaned Write**: Create a holding for a stock ticker that is 200 chars long.
9. **Mutation Gaps**: Update only the `shares` in a holding without ownership check.
10. **Query Scrape**: Attempt to list ALL users via `isSignedIn()` blanket rule.
11. **Timestamp Forgery**: Set a `createdAt` in the past manually instead of `request.time`.
12. **Role Escalation**: Add an `isAdmin: true` field to User document.

## Test Runner (Firestore Rules Test)
(In reality, I'll generate the `firestore.rules` directly based on these principles).
