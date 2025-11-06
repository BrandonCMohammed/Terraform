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

output "sg" {
    value = data.terraform_remote_state.sg.outputs.vpc_ep_sg_id
}