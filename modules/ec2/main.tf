data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = [var.ami_name_filter]
  }
}

resource "aws_instance" "public" {
  count                     = length(var.public_subnet_ids)
  ami                       = data.aws_ami.amazon_linux.id
  instance_type             = var.instance_type
  subnet_id                 = var.public_subnet_ids[count.index]
  vpc_security_group_ids    = [var.public_sg_id]
  associate_public_ip_address = true

  tags = {
    Name = "public-ec2-${count.index + 1}"
    Tier = "public"
  }
}

resource "aws_instance" "private" {
  count                  = length(var.private_subnet_ids)
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = var.private_subnet_ids[count.index]
  vpc_security_group_ids = [var.private_sg_id]
  associate_public_ip_address = false

  tags = {
    Name = "private-ec2-${count.index + 1}"
    Tier = "private"
  }
}
