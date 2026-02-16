#!/bin/bash
#!/bin/bash
export PATH=/usr/local/bin:/usr/bin:/bin

LOG_FILE="/home/ubuntu/aws_report_$(date +%Y-%m-%d_%H-%M-%S).log"

echo "AWS Resource Report - $(date)" >> $LOG_FILE
echo "------------------------------------" >> $LOG_FILE
#
#
##############
# Author: Vanshika Jaiswal
# Date: 16th-Feb
# 
# Version: v1
#
# This script will report the AWS resource usage
# #############
#
set -x
# AWS S3
# AWS EC2
# AWS Lambda
# AWS IAM Users

# list s3 buckets
echo "Print list of s3 buckets" >> $LOG_FILE
aws s3 ls >> $LOG_FILE

# list EC2 Instance
echo "Print list of EC2 Instances" >> $LOG_FILE
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'  >> $LOG_FILE

# list AWS Lamda functions
echo "Print list of AWS-Lambda Functions" >> $LOG_FILE
aws lambda list-functions  >> $LOG_FILE

# list IAM users
echo "Print list of IAM Users" >>  $LOG_FILE
aws iam list-users  >> $LOG_FILE
