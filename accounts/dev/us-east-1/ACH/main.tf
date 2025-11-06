module "ACH" {
    source = "../../../../applications/ACH"
    vpc_security_group_ids = [data.terraform_remote_state.sg.outputs.ec2_sg_id]
    subnet_ids = data.terraform_remote_state.vpc.outputs.vpc_private_subnets
    
    availability_zone = data.terraform_remote_state.vpc.outputs.vpc_azs
    db_subnet_group_name = data.terraform_remote_state.vpc.outputs.database_subnet_group
    vpc_id = data.terraform_remote_state.vpc.outputs.vpc_id
    alb_security_group_id = data.terraform_remote_state.sg.outputs.ach_alb_id
}