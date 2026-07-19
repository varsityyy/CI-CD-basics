locals {
  bucket_name = "my-portfolio-bucket"
}

output "least_privilege_policy" {
  value = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject"
        ]
        Resource = "arn:aws:s3:::${local.bucket_name}/*"
      }
    ]
  })
}