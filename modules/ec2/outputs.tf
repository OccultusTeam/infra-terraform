output "k3s_control_plane_public_ip" {
  description = "K3s control plane public IP address"
  value       = aws_instance.k3s_control_plane.public_ip
}

# output "k3s_worker_node1_public_ip" {
#   description = "K3s worker node1 public IP address"
#   value       = aws_instance.k3s_worker_node1.public_ip
# }

# output "k3s_worker_node2_public_ip" {
#   description = "K3s worker node2 public IP address"
#   value       = aws_instance.k3s_worker_node2.public_ip
# }
