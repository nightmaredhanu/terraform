
provider "aws" {
  region = var.region
}

resource "aws_s3_bucket" "demo_bucket" {
  bucket = var.bucket_name

  tags = {
    Env = "dev"
  }
}
resource "aws_instance" "demo_ec2_instance" {
  ami               = "ami-0389f259f4c545f2e"
  availability_zone = "us-east-1a"
  instance_type     = "t3.micro"
  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }
  ebs_block_device {
    volume_size = 20
    device_name = "/dev/sdh"
    volume_type = "gp3"
  }
  tags = {
    Name = "demo-ec2"
  }

}

