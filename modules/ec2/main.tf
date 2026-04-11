resource "aws_instance" "k3s_control_plane" {
  region        = var.region
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type_control_plane
}

resource "aws_instance" "k3s_worker_node1" {
  region        = var.region
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type_worker
}

resource "aws_instance" "k3s_worker_node2" {
  region        = var.region
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type_worker
}
