resource "aws_internet_gateway" "PathnexIGW" {
  vpc_id = aws_vpc.PathnexVPC.ID

  tags = {
    Name = "Pathnex-IGW"
  }
}
  
