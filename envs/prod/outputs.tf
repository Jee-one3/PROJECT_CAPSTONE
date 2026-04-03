output "instance_id" {
  value = module.ec2.instance_id
}

output "alb_dns_name" {
  value = module.alb.alb_dns_name
}