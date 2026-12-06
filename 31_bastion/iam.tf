resource "aws_iam_policy" "bastion" {
  name        = "${local.env_name}-bastion-policy"
  path        = "/"
  description = "My bastion resource policy"
  tags        = local.tags

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Sid" : "Statement1",
        "Effect" : "Allow",
        "Action" : "*",
        "Resource" : "*"
      }
    ]
  })
}

#AWS IAM ROLE TO BASTION SERVER WITH TRUST POLICY
resource "aws_iam_role" "bastion" {
  name = "${local.env_name}-bastion-role"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags = local.tags
}

#IAM POCLICY AND ROLE ATTACTMENT FOR BASTION

resource "aws_iam_role_policy_attachment" "bastion" {
  role       = aws_iam_role.bastion.name
  policy_arn = aws_iam_policy.bastion.arn
}

#IAM INSTANCE PROFILE FOR BASTION
resource "aws_iam_instance_profile" "bastion" {
  name = "${local.env_name}-bastion-profile"
  role = aws_iam_role.bastion.name
}

