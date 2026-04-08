output "vpc_id" {
  value = aws_vpc.vpc-dev.id
}

output "public_subnet_ids" {
  value = [
    aws_subnet.public_subnet_dev.id,
    aws_subnet.public_subnet_dev_2.id
  ]
}


