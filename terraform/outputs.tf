output "ec2_public_ip" {
  description = "Public IP address of SynthBook EC2 application host"
  value       = aws_instance.synthbook_app.public_ip
}

output "ec2_public_dns" {
  description = "Public DNS of SynthBook EC2 application host"
  value       = aws_instance.synthbook_app.public_dns
}

output "rds_endpoint" {
  description = "PostgreSQL RDS connection endpoint"
  value       = aws_db_instance.synthbook_rds.endpoint
}

output "s3_bucket_name" {
  description = "S3 bucket name for model artifacts & media"
  value       = aws_s3_bucket.synthbook_assets.id
}
