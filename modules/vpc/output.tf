output "vpc_id" {
  value = module.vpc.vpc_id
}

output "vpc_azs" {
  value = module.vpc.azs
}

output "vpc_private_subnets" {
  value = module.vpc.private_subnets
}

output "vpc_public_subnets" {
  value = module.vpc.public_subnets
}

output "vpc_default_security_group_id" {
  value = module.vpc.default_security_group_id
}

output "private_subnet_objects" {
  value = module.vpc.private_subnet_objects
}

output "database_subnet_group" {
  value = module.vpc.database_subnet_group
}

output "database_subnet_group_name" {
  value = module.vpc.database_subnet_group_name
}

output "private_route_table_ids" {
  value = module.vpc.private_route_table_ids
}

output "database_subnet_ids" {
  value = module.vpc.database_subnets
}