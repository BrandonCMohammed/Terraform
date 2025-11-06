module "project1_dev_ec2_1" {
  source = "../../../../applications/arch_satish_gave_me"

  ec2_name = "Primary"

  ec2_instance_type          = "t2.micro"
  ec2_ami                    = "ami-0345f44fe05216fc4" # 2022 Windows server
  ec2_vpc_security_group_ids = [data.terraform_remote_state.vpc.outputs.vpc_default_security_group_id]

  ec2_subnet_id              = data.terraform_remote_state.vpc.outputs.vpc_private_subnets[0]
  ec2_availability_zone      = data.terraform_remote_state.vpc.outputs.vpc_azs[0]

  ec2_tags = var.ec2_tags
}

module "project1_dev_ec2_2" {
  source = "../../../../applications/arch_satish_gave_me"

  ec2_name = "Secondary"

  ec2_instance_type          = "t2.micro"
  ec2_ami                    = "ami-0345f44fe05216fc4" # 2022 Windows server
  ec2_vpc_security_group_ids = [data.terraform_remote_state.vpc.outputs.vpc_default_security_group_id]

  ec2_subnet_id              = data.terraform_remote_state.vpc.outputs.vpc_private_subnets[0]
  ec2_availability_zone      = data.terraform_remote_state.vpc.outputs.vpc_azs[0]

  ec2_tags = var.ec2_tags
}

module "project1_dev_ec2_3" {
  source = "../../../../applications/arch_satish_gave_me"

  ec2_name = "BCP"

  ec2_instance_type          = "t2.micro"
  ec2_ami                    = "ami-0345f44fe05216fc4" # 2022 Windows server
  ec2_vpc_security_group_ids = [data.terraform_remote_state.vpc.outputs.vpc_default_security_group_id]

  ec2_subnet_id              = data.terraform_remote_state.vpc.outputs.vpc_private_subnets[1]
  ec2_availability_zone      = data.terraform_remote_state.vpc.outputs.vpc_azs[1]

  ec2_tags = var.ec2_tags
}

module "dlm" {
  source = "../../../../modules/dlm"

  
}