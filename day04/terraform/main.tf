provider "aws" {
  region = "us-east-1"
}

resource "aws_key_pair" "pathnexkey" {
  key_name   = "pathnexkey"
  public_key = "ssh-rsa AAAA...."
}

resource "aws_instance" "pathnexEC2" {
  ami           = "ami-0abcd1234abcd1234"
  instance_type = "c6i.8xlarge"
  key_name      = aws_key_pair.pathnexkey.key_name

  tags = {
    Name = "Pathnex-EC2"
  }
}
