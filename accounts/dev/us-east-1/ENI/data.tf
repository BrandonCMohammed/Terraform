data "terraform_remote_state" "vpc"{
    backend = "local"

    config = {
        path = "../VPC/terraform.tfstate"

    }
}

data "terraform_remote_state" "ec2"{
    backend = "local"

    config = {
        path = "../arch_satish_game_me/terraform.tfstate"

    }
}

# output "ec2_state" {
#     value = data.terraform_remote_state.ec2.outputs
# }