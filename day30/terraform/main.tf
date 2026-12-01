resource "aws_vpc" "pathnex_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-vpc"
  }
}

resource "aws_subnet" "pathnex_public" {
  vpc_id                  = aws_vpc.pathnex_vpc.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet"
  }
}

resource "aws_subnet" "pathnex_private" {
  vpc_id            = aws_vpc.pathnex_vpc.id
  cidr_block        = var.private_subnet_cidr
  availability_zone = data.aws_availability_zones.available.names[0]

  tags = {
    Name = "${var.project_name}-private-subnet"
  }
}
resource "aws_internet_gateway" "pathnex_igw" {
  vpc_id = aws_vpc.pathnex_vpc.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}
resource "aws_route_table" "pathnex_public_rt" {
  vpc_id = aws_vpc.pathnex_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.pathnex_igw.id
  }

  tags = {
    Name = "${var.project_name}-public-rt"
  }
}

resource "aws_route_table_association" "pathnex_public_rta" {
  subnet_id      = aws_subnet.pathnex_public.id
  route_table_id = aws_route_table.pathnex_public_rt.id
}
resource "aws_security_group" "pathnex_app_sg" {
  name        = "${var.project_name}-app-sg"
  description = "Security group for Pathnex application"
  vpc_id      = aws_vpc.pathnex_vpc.id

  ingress {
    description = "HTTP application access"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH from trusted IP only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-app-sg"
  }
}
resource "aws_instance" "pathnex_app" {
  ami                    = var.ami_id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.pathnex_public.id
  vpc_security_group_ids = [aws_security_group.pathnex_app_sg.id]

  associate_public_ip_address = true

  tags = {
    Name = "${var.project_name}-app-server"
  }
}
data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_subnet" "pathnex_private_2" {
  vpc_id            = aws_vpc.pathnex_vpc.id
  cidr_block        = var.private_subnet_2_cidr
  availability_zone = data.aws_availability_zones.available.names[1]

  tags = {
    Name = "${var.project_name}-private-subnet-2"
  }
}

resource "aws_db_subnet_group" "pathnex_db_subnets" {
  name = "${var.project_name}-db-subnet-group"
  subnet_ids = [
    aws_subnet.pathnex_private.id,
    aws_subnet.pathnex_private_2.id
  ]

  tags = {
    Name = "${var.project_name}-db-subnet-group"
  }
}

resource "aws_security_group" "pathnex_db_sg" {
  name        = "${var.project_name}-db-sg"
  description = "Allow MySQL only from Pathnex application"
  vpc_id      = aws_vpc.pathnex_vpc.id

  ingress {
    description     = "MySQL from application security group"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.pathnex_app_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-db-sg"
  }
}

resource "aws_db_instance" "pathnex_db" {
  identifier             = "${var.project_name}-database"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  storage_type           = "gp3"
  db_name                = "pathnexdb"
  username               = var.db_username
  password               = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.pathnex_db_subnets.name
  vpc_security_group_ids = [aws_security_group.pathnex_db_sg.id]
  publicly_accessible    = false
  skip_final_snapshot    = true

  tags = {
    Name = "${var.project_name}-database"
  }
}
