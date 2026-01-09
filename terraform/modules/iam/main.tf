# terraform/modules/iam/main.tf

resource "aws_iam_role" "ec2" {
  # Suffixe -tf pour éviter le conflit avec le rôle déjà existant
  name = "${var.project_name}-ec2-role-tf"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = { Service = "ec2.amazonaws.com" }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_instance_profile" "ec2" {
  # Suffixe -tf pour éviter le conflit avec le profile déjà existant
  name = "${var.project_name}-ec2-profile-tf"
  role = aws_iam_role.ec2.name
}

# SSM (accès/gestion des instances sans SSH)
resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ec2.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# CloudWatch agent (logs/metrics)
resource "aws_iam_role_policy_attachment" "cloudwatch" {
  role       = aws_iam_role.ec2.name
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
}

# (Optionnel) S3 full access pour les médias (simple pour projet)
resource "aws_iam_role_policy_attachment" "s3" {
  role       = aws_iam_role.ec2.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}
