module "az1_eni"{
    source = "../../../../modules/eni"
    aws_network_interface_subnet_id = data.terraform_remote_state.vpc.outputs.vpc_public_subnets[0]
    aws_network_interface_private_ips = ["10.0.0.50"]
    aws_network_interface_security_groups = [data.terraform_remote_state.vpc.outputs.vpc_default_security_group_id]
    ec2_instance_id     = data.terraform_remote_state.ec2.outputs.Primary_ec2_id
}

module "az2_eni"{
    source = "../../../../modules/eni"
    aws_network_interface_subnet_id = data.terraform_remote_state.vpc.outputs.vpc_public_subnets[1]
    aws_network_interface_private_ips = ["10.0.0.51"]
    aws_network_interface_security_groups = [data.terraform_remote_state.vpc.outputs.vpc_default_security_group_id]
    ec2_instance_id     = data.terraform_remote_state.ec2.outputs.BCP_ec2_id
}