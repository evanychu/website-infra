#!/bin/bash -xe
# Delete a CloudFormation stack for the data EBS volume.

source global-vars.sh
aws cloudformation delete-stack --stack-name "${StackName}"
