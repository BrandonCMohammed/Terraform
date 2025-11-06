data "terraform_remote_state" "vpc"{
    backend = "local"

    config = {
        path = "../VPC/terraform.tfstate"

    }
}

# data "terraform_remote_state" "sg"{
#     backend = "local"

#     config = {
#         path = "../SG/terraform.tfstate"

#     }
# }

output "vpc_outputs" {
    value = data.terraform_remote_state.vpc.outputs.vpc_public_subnets
}