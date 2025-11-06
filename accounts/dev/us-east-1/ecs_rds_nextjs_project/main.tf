module "project"{
    source="../../../../applications/ecs+rds+nextjs project"
    vpc_security_group_ids = [data.terraform_remote_state.sg.outputs.rds_sg_id]
    subnet_ids = data.terraform_remote_state.vpc.outputs.vpc_public_subnets
    # db_subnet_group_name = data.terraform_remote_state.vpc.outputs.database_subnet_group_name
}

