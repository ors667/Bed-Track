# Bed-Track

Terraform for BedTrack, the real-time bed availability tracking service.
Everything in this repository's root provisions AWS infrastructure in
`us-west-2`: the event queue and its dead-letter queue, the Lambda processor,
the DynamoDB table holding real-time bed state, the alert topic, the audit
archive bucket, and the customer-managed key all of them encrypt with.

## Layout

| File | What it provisions |
| --- | --- |
| `lambda.tf` | The event processor and its VPC wiring |
| `sqs.tf` | The main queue and the dead-letter queue |
| `database.tf` | The DynamoDB table and its index |
| `sns.tf` | The care-coordinator alert topic |
| `s3.tf` | The audit archive bucket |
| `kms.tf` | The single customer-managed key |
| `iam.tf` | The Lambda execution role |
| `variables.tf`, `outputs.tf`, `versions.tf` | Inputs, outputs, provider pins |

## Documentation

Engineering documentation lives under `docs/`. This file is not part of it — it
describes the repository, not the service, and the documentation tooling is
scoped to `docs/` rather than to the whole repository for exactly that reason.

## Before you change anything

This service is in PHI scope. Encryption at rest and in transit is not
configurable, the region is not negotiable without CISO sign-off, and the audit
archive's six-year expiry is a HIPAA floor rather than a default.
