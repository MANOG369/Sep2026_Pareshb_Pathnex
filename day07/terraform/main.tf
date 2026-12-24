provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "PathnexEC2" {
  ami           = "ami-xxxxxxxx"
  instance_type = "t3.micro"

  tags = {
    Name = "Pathnex-Day07"
  }
}
