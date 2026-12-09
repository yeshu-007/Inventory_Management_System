output "vpc_id" {
  description = "ID of the inventory management VPC"
  value       = aws_vpc.ims.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = aws_subnet.private.id
}

output "ec2_instance_id" {
  description = "ID of the proposed EC2 instance"
  value       = aws_instance.ims.id
}

output "s3_bucket_name" {
  description = "Name of the proposed S3 bucket"
  value       = aws_s3_bucket.ims.id
}
