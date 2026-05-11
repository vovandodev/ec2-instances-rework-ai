# EC2 Instance 1
resource "aws_instance" "amazon_linux" {
  ami                    = data.aws_ami.hc-base-ubuntu-2404["amd64"].id
  instance_type          = "t2.micro"
  key_name               = var.public_key != "" ? aws_key_pair.demo_key[0].key_name : null
  vpc_security_group_ids = [aws_security_group.demo_sg.id]
  subnet_id              = data.aws_subnet.default.id

  tags = {
    Name    = "${var.project_name}-amazon-linux-${random_id.instance_suffix[0].hex}"
    Project = var.project_name
    OS      = "Ubuntu 24.04"
    Managed = "terraform"
  }
}

# EC2 Instance 2
resource "aws_instance" "ubuntu" {
  ami                    = data.aws_ami.hc-base-ubuntu-2404["amd64"].id
  instance_type          = "t2.micro"
  key_name               = var.public_key != "" ? aws_key_pair.demo_key[0].key_name : null
  vpc_security_group_ids = [aws_security_group.demo_sg.id]
  subnet_id              = data.aws_subnet.default.id

  tags = {
    Name    = "${var.project_name}-ubuntu-${random_id.instance_suffix[1].hex}"
    Project = var.project_name
    OS      = "Ubuntu 24.04"
    Managed = "terraform"
  }
}

# EC2 Instance 3
resource "aws_instance" "debian" {
  ami                    = data.aws_ami.hc-base-ubuntu-2404["amd64"].id
  instance_type          = "t2.micro"
  key_name               = var.public_key != "" ? aws_key_pair.demo_key[0].key_name : null
  vpc_security_group_ids = [aws_security_group.demo_sg.id]
  subnet_id              = data.aws_subnet.default.id

  tags = {
    Name    = "${var.project_name}-debian-${random_id.instance_suffix[2].hex}"
    Project = var.project_name
    OS      = "Ubuntu 24.04"
    Managed = "terraform"
  }
}

# EC2 Instance 4
resource "aws_instance" "centos" {
  ami                    = data.aws_ami.hc-base-ubuntu-2404["amd64"].id
  instance_type          = "t2.micro"
  key_name               = var.public_key != "" ? aws_key_pair.demo_key[0].key_name : null
  vpc_security_group_ids = [aws_security_group.demo_sg.id]
  subnet_id              = data.aws_subnet.default.id

  tags = {
    Name    = "${var.project_name}-centos-${random_id.instance_suffix[3].hex}"
    Project = var.project_name
    OS      = "Ubuntu 24.04"
    managed = "terraform"
  }
}

# EC2 Instance 5
resource "aws_instance" "fedora" {
  ami                    = data.aws_ami.hc-base-ubuntu-2404["amd64"].id
  instance_type          = "t2.micro"
  key_name               = var.public_key != "" ? aws_key_pair.demo_key[0].key_name : null
  vpc_security_group_ids = [aws_security_group.demo_sg.id]
  subnet_id              = data.aws_subnet.default.id

  tags = {
    Name    = "${var.project_name}-fedora-${random_id.instance_suffix[4].hex}"
    Project = var.project_name
    OS      = "Ubuntu 24.04"
    managed = "terraform"
  }
}
