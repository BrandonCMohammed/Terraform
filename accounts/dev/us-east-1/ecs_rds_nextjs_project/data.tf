data "terraform_remote_state" "vpc"{
    backend = "local"

    config = {
        path = "../VPC/terraform.tfstate"

    }
}

data "terraform_remote_state" "sg"{
    backend = "local"

    config = {
        path = "../SG/terraform.tfstate"

    }
}

data "terraform_remote_state" "alb"{
    backend = "local"

    config = {
        path = "../alb/terraform.tfstate"

    }
}

# output "vpc_subnets_state" {
#     value = data.terraform_remote_state.vpc.outputs.vpc_private_subnets
# }