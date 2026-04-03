output "igw_id" {
  value = aws_internet_gateway.this.id
}

output "nat_id" {
  value = aws_nat_gateway.this.id
}