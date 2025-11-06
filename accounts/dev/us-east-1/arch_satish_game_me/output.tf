output "Primary_ec2_id" {
    value = module.project1_dev_ec2_1.ec2_id
}

output "Secondary_ec2_id" {
    value = module.project1_dev_ec2_2.ec2_id
}

output "BCP_ec2_id" {
    value = module.project1_dev_ec2_2.ec2_id
}