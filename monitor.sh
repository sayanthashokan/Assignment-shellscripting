#!/bin/bash
####################
#Author:sayanthzoople@gmail.com
#Date:4/12/26
#Version:V1
####################
#AWS Monitoring Script
####################
#Services:
#AWS EC2
#AWS S3
#AWS IAM
#AWS LAMBDA
####################
echo "----------This is the public of EC2 instances.----------"
aws ec2 describe-instances | jq '.Reservations[].Instances[].PublicIpAddress'
echo "----------These are private ip of ec2 instances------------"
aws ec2 describe-instances | jq '.Reservations[].Instances[].PrivateIpAddress'
echo "------------------------------------------------------"
#List of S3 buckets:
echo "----------This is the list of S3 buckets.----------"
aws s3 ls
echo "---------------------------------------------------"
#List of IAM users:
echo "----------This is the list of IAM users.----------"
aws iam list-users
echo "--------------------------------------------------"
#List of Lambda functions:
echo "----------This is the list of Lambda functions.----------"
aws lambda list-functions
echo "---------------------------------------------------------"



echo "----------CPU USAGE----------"
top -bn1
echo "-----------------------------"

echo "----------MEMORY USAGE----------"
free -h
echo "--------------------------------"

echo "----------DISK USAGE---------"
df -h
echo "-----------------------------"

####################
