#!/bin/bash -xe
# Deploy a CloudFormation stack for the data EBS volume.

source global-vars.sh

aws cloudformation deploy \
  --stack-name "${StackName}" \
  --template-file "${TemplateFileName}" \
  --parameter-overrides \
    "VolumeName=${VolumeName}" \
    "AvailabilityZone=${AvailabilityZone}" \
    "VolumeSize=${VolumeSize}" \
    "VolumeType=${VolumeType}"
