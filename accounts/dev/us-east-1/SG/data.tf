data "terraform_remote_state" "vpc"{
    backend = "local"

    config = {
        path = "../VPC/terraform.tfstate"

    }
}

# output "vpc_state" {
#     value = data.terraform_remote_state.vpc
# }