output "module_ec2_k3s_control_plane" {
  description = "K3s control plane public IP address"
  value       = module.ec2.k3s_control_plane_public_ip
}

# output "module_ec2_k3s_worker_node1" {
#   description = "K3s worker node1 public IP address"
#   value       = module.ec2.k3s_worker_node1_public_ip
# }

# output "module_ec2_k3s_worker_node2" {
#   description = "K3s worker node2 public IP address"
#   value       = module.ec2.k3s_worker_node2_public_ip
# }
