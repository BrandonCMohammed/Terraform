# module "ecm" {
#     source  = "../../../../applications/ECM"
#     subnet_ids = data.terraform_remote_state.vpc.outputs.vpc_public_subnets
#     vpc_id = data.terraform_remote_state.vpc.outputs.vpc_id
# }