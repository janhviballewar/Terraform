data "aws_security_group" "default_sg" {
  name = "default"
}
resource "aws_instance" "ec2" {
  ami = var.ami
  instance_type = var.instance_type
  key_name = var.key_name
  vpc_security_group_ids = [ var.default_sg ]

  root_block_device {
    volume_size = var.volume_size
    volume_type = var.volume_type
  }
  tags = {
    Name = "my_instance"
  }
  user_data = file("/root/Terraform/Day-2/user-data.sh")
}