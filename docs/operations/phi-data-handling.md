# PHI Data Handling — Operations

**Scope:** BedTrack, production, us-west-2.
**Audience:** anyone on the on-call rota who may have to look at a message body.

## The rule that matters most

Bed status events carry PHI. That is easy to forget, because a bed event looks
like nothing — a ward identifier, a bed identifier, a status, a timestamp. It is
still PHI, because it is a record about an identifiable patient's presence in a
facility, and it is treated as PHI everywhere it goes.

The practical consequence: a message body is never copied out of AWS. Not into a
ticket, not into a chat thread, not into a local file while you debug. If you
need to share what a message contained, share the error and the message
identifier, and let whoever needs the body read it in place.

## Reading a dead-letter message

Failed events land in the dead-letter queue after three attempts. To understand
one:

1. Read it from the queue in the console or with the CLI. Do not download it.
2. Note the message identifier and the failure reason.
3. Put the identifier and the reason in the ticket. Not the body.

## Re-driving

Messages are re-driven back onto the main queue once the underlying cause is
fixed. Re-drive the whole batch rather than picking messages individually — a
selectively re-driven batch leaves the rest sitting in the dead-letter queue
where the next responder will read them as new failures.

## What is retained, and for how long

Real-time state has a ninety-day time-to-live. The long-term record is the audit
archive in S3, which transitions to Glacier at one year and expires at six. Six
years is the HIPAA minimum, not a target — nothing should be written that shortens
it, and nothing should be deleted from the archive by hand.

## Region

Everything stays in us-west-2. Moving PHI out of that region needs CISO sign-off
before, not after.
