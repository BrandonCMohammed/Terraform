output "vpc_id" {
  value = module.project1_vpc.vpc_id
}

output "vpc_azs" {
  value = module.project1_vpc.vpc_azs
}

output "vpc_private_subnets" {
  value = module.project1_vpc.vpc_private_subnets
}

output "vpc_public_subnets" {
  value = module.project1_vpc.vpc_public_subnets
}

output "vpc_default_security_group_id" {
  value = module.project1_vpc.vpc_default_security_group_id
}

output "private_subnet_objects" {
  value = module.project1_vpc.private_subnet_objects
}

output "database_subnet_group" {
  value = module.project1_vpc.database_subnet_group
}

output "test"{
  value = module.project1_vpc
}

output "private_route_table_ids" {
  value = module.project1_vpc.private_route_table_ids
}

output "database_subnet_ids" {
  value = module.project1_vpc.database_subnet_ids
}

output "database_subnet_group_name" {
  value = module.project1_vpc.database_subnet_group_name
}