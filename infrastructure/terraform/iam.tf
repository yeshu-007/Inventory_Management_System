resource "aws_iam_role" "ims_ec2" {
  name = "${var.project_name}-${var.environment}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_policy" "ims_s3" {
  name        = "${var.project_name}-${var.environment}-s3-policy"
  description = "S3 read access for the proposed EC2 instance"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "s3:GetObject",
        "s3:ListBucket"
      ]
      Resource = [
        aws_s3_bucket.ims.arn,
        "${aws_s3_bucket.ims.arn}/*"
      ]
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ims" {
  role       = aws_iam_role.ims_ec2.name
  policy_arn = aws_iam_policy.ims_s3.arn
}

resource "aws_iam_instance_profile" "ims" {
  name = "${var.project_name}-${var.environment}-instance-profile"
  role = aws_iam_role.ims_ec2.name
}
