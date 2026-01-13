# Secure Counter (Sui Move)

A shared Counter on Sui that anyone can read, but only the owner (creator) can increment.

## Commands
- Build: `sui move build`
- Publish: `sui client publish`
- Create counter: `sui client call --package <PACKAGE> --module counter --function create_counter`
- Increment: `sui client call --package <PACKAGE> --module counter --function increment --args <COUNTER_OBJECT_ID>`
- Read value: `sui client object <COUNTER_OBJECT_ID>`
