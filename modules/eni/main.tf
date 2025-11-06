resource "aws_network_interface" "this" {
  subnet_id       = var.aws_network_interface_subnet_id
  private_ips     = var.aws_network_interface_private_ips
  security_groups = var.aws_network_interface_security_groups
  attachment {
    instance     = var.ec2_instance_id
    device_index = 0
  }
}
