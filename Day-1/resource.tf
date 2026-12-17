resource "aws_instance" "ec2" {
    ami = "ami-0d8b9c31ac1c908f3"
    instance_type = "t3.micro"
    key_name = "AWS"
    vpc_security_group_ids = ["sg-004f59fbc5bd80ebf"]
    tags = {
        Name = "my-instance"
    }
}

resource "aws_s3_bucket" "s3" {
    bucket = "itsjanhvi.space"
    tags = {
      Name = "itsjanhvi.space"
    }
}