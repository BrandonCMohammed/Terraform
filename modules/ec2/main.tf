module "ec2_instance" {
  source = "terraform-aws-modules/ec2-instance/aws"

  # Name of ec2
  name = var.name

  # Basic configurations
  ami                    = var.ami
  instance_type          = var.instance_type
  availability_zone      = var.availability_zone
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.vpc_security_group_ids


  # Tags
  tags = var.tags

}
