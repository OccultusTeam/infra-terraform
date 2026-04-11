resource "aws_instance" "k3s_control_plane" {
  region        = var.region
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type_control_plane
  key_name      = aws_key_pair.ssh_ec2_key.key_name

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required" # 強制 IMDSv2
    http_put_response_hop_limit = 1
  }
}

# resource "aws_instance" "k3s_worker_node1" {
#   region        = var.region
#   ami           = data.aws_ami.ubuntu.id
#   instance_type = var.instance_type_worker
#   key_name      = aws_key_pair.ssh_ec2_key.key_name

#   metadata_options {
#     http_endpoint               = "enabled"
#     http_tokens                 = "required" # 強制 IMDSv2
#     http_put_response_hop_limit = 1
#   }
# }

# resource "aws_instance" "k3s_worker_node2" {
#   region        = var.region
#   ami           = data.aws_ami.ubuntu.id
#   instance_type = var.instance_type_worker
#   key_name      = aws_key_pair.ssh_ec2_key.key_name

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
