output "azs" {
  value = local.azs
}

output "vpc_id" {
  value = aws_vpc.main.id
}

output "private_subnet_ids" {
  # value = aws_subnet.private.id
  value = { for i, private in aws_subnet.private : i => private.id }
}

output "public_subnet_ids" {
  value = { for j, public in aws_subnet.public : j => public.id }
}