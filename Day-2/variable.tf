variable "ami" {
  default = "ami-0d8b9c31ac1c908f3"
}
variable "instance_type" {
  default = "t3.micro"
}
variable "key_name" {
  default = "key_name"
}
variable "default_sg" {
  default = "sg-004f59fbc5bd80ebf"
}
variable "volume_size" {
  default = 10
}
variable "volume_type" {
  default = "gp3"
}