resource "aws_vpc" "pathnex_vpc" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_instance" "pathnex_app" {
  ami             = "ami-0abcd1234abcd1234"
  instance_type   = "t2.medium"
  subnet_id       = aws_subnet.pathnex_subnet.id
  security_groups = [aws_security_group.pathnex_sg.name]
}
