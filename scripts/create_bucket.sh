#!/usr/bin/env bash
set -euo pipefail

REGION="us-east-1"
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)

for ENV in dev staging prod; do
  B="heh-tfstate-${ENV}-${ACCOUNT_ID}"

  aws s3api create-bucket --bucket "$B" --region "$REGION"

  aws s3api put-public-access-block --bucket "$B" \
    --public-access-block-configuration \
    "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"

  aws s3api put-bucket-versioning --bucket "$B" \
    --versioning-configuration Status=Enabled

  aws s3api put-bucket-encryption --bucket "$B" \
    --server-side-encryption-configuration \
    '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'
done