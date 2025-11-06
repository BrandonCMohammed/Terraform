module "project1_ec2_1" {

  source = "../../modules/ec2"

  name = var.ec2_name

  instance_type          = var.ec2_instance_type
  ami                    = var.ec2_ami
  vpc_security_group_ids = var.ec2_vpc_security_group_ids
  subnet_id              = var.ec2_subnet_id
  availability_zone      = var.ec2_availability_zone

  tags = var.ec2_tags
}