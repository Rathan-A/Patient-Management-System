#!/usr/bin/env bash
set -e  # Stops the script if any command fails

# Uncomment to delete the old stack first:
# aws --endpoint-url=http://localhost:4566 cloudformation delete-stack \
#     --stack-name patient-management

aws --endpoint-url=http://localhost:4566 cloudformation deploy \
    --stack-name patient-management \
    --template-file "./cdk.out/localstack.template.json"

aws --endpoint-url=http://localhost:4566 elbv2 describe-load-balancers \
    --query "LoadBalancers[0].DNSName" \
    --output text