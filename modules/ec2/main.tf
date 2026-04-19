resource "aws_instance" "k3s_control_plane" {
  region                 = var.region
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type_control_plane
  key_name               = aws_key_pair.ssh_ec2_key.key_name
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  tags = {
    Name    = "${var.project_name}-server"
    Project = var.project_name
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required" # 強制 IMDSv2
    http_put_response_hop_limit = 1
  }
}

# resource "aws_instance" "k3s_worker_agent" {
#   count         = 1
#   region        = var.region
#   ami           = data.aws_ami.ubuntu.id
#   instance_type = var.instance_type_worker
#   key_name      = aws_key_pair.ssh_ec2_key.key_name

#   tags = {
#     Name    = "${var.project_name}-agent-${count.index + 1}"
#     Project = var.project_name
#   }

#   metadata_options {
#     http_endpoint               = "enabled"
#     http_tokens                 = "required" # 強制 IMDSv2
#     http_put_response_hop_limit = 1
#   }
# }

resource "aws_key_pair" "ssh_ec2_key" {
  key_name   = "aws-ssh-connect-ec2-key"
  public_key = file("${path.module}/ssh/aws-ssh-connect-ec2-key.pub")
}

resource "aws_security_group" "ec2_sg" {
  name   = "${var.project_name}-sg"
  vpc_id = var.vpc_id

  ingress {
    description = "Allow SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow all EC2 worker node communication"
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "${var.project_name}-sg"
    Project = var.project_name
  }
}

