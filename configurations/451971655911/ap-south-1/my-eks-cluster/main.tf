module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = var.cluster_name
  kubernetes_version = var.kubernetes_version

  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  endpoint_public_access  = var.endpoint_public_access
  endpoint_private_access = var.endpoint_private_access

  enable_cluster_creator_admin_permissions = true

  enabled_log_types = var.cluster_logging_enabled ? [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ] : []

  eks_managed_node_groups = {
    (var.node_group_name) = {
      instance_types = [var.instance_type]
      capacity_type  = var.capacity_type

      min_size     = var.min_size
      max_size     = var.max_size
      desired_size = var.desired_size

      disk_size = var.disk_size
      ami_type  = var.ami_type

      use_custom_launch_template = false

      labels = var.node_labels

      taints = {
        for taint in var.node_taints :
        taint.key => {
          key    = taint.key
          value  = taint.value
          effect = taint.effect
        }
      }

      remote_access = var.remote_access_enabled ? {
        ec2_ssh_key               = var.ec2_key_pair
        source_security_group_ids = [var.remote_access_security_group_id]
      } : null

      update_config = var.update_config
    }
  }

  tags = {
    ManagedBy   = "CloudProvisioner"
    ClusterName = var.cluster_name
  }
}
