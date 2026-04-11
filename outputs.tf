output "module_k3s_control_plane" {
  description = "K3s control plane public IP address"
  value       = module.ec2.k3s_control_plane_public_ip
}
