#!/bin/bash
set -eux
exec > /var/log/user_data_debug.log 2>&1

apt-get update -y
DEBIAN_FRONTEND=noninteractive apt-get install -y nginx awscli mysql-client

echo "<h1>Terraform provisiond EC2</h1><p>Instance initializes at $(data)</p>" > /var/www/html/index.html
systemctl enable nginx
systemctl start nginx

mkdir -p var/log/myapp

echo "EC2 started at $(date)" >> /var/log/myapp/myapp.log

if aws s3 ls "s3://${var.s3_bucket_name}"; then
    echo "S3 accessible from EC2" >> /var/log/myapp/myapp.log
else
    echo "S3 not accessible (expected if bucket or IAM not ready)" >> /vr/log/myapp/myapp.log || true