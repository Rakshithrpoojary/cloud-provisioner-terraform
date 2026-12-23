
variable "target_role_arn" {
  description = "IAM role ARN to assume for EKS provisioning"
  type        = string
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
}

variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
}

variable "subnet_ids" {
  description = "Existing subnet IDs"
  type        = list(string)
}

variable "endpoint_public_access" {
  description = "Enable public Kubernetes API endpoint"
  type        = bool
  default     = false
}

variable "endpoint_private_access" {
  description = "Enable private Kubernetes API endpoint"
  type        = bool
  default     = true
}

variable "node_group_name" {
  description = "Managed node group name"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "capacity_type" {
  description = "Node group capacity type"
  type        = string
  default     = "ON_DEMAND"

  validation {
    condition     = contains(["ON_DEMAND", "SPOT"], var.capacity_type)
    error_message = "Capacity type must be ON_DEMAND or SPOT."
  }
}

variable "min_size" {
  description = "Minimum node count"
  type        = number
}

variable "desired_size" {
  description = "Desired node count"
  type        = number
}

variable "max_size" {
  description = "Maximum node count"
  type        = number
}

variable "disk_size" {
  description = "Node disk size in GiB"
  type        = number
  default     = 20
}

variable "ami_type" {
  description = "EKS node AMI type"
  type        = string
  default     = "AL2023_x86_64_STANDARD"
}

variable "node_labels" {
  description = "Kubernetes labels for worker nodes"
  type        = map(string)
  default     = {}
}

variable "node_taints" {
  description = "Kubernetes taints for worker nodes"
  type = list(object({
    key    = string
    value  = string
    effect = string
  }))
  default = []
}

variable "update_config" {
  description = "Node group update configuration"
  type = object({
    max_unavailable            = optional(number)
    max_unavailable_percentage = optional(number)
  })
  default = {}
}

variable "cluster_logging_enabled" {
  description = "Enable EKS control plane logging"
  type        = bool
  default     = true
}

variable "aws_region" {
  description = "AWS region where the EKS cluster will be created"
  type        = string
}

variable "remote_access_enabled" {
  description = "Enable SSH access to worker nodes"
  type        = bool
  default     = false
}

variable "ec2_key_pair" {
  description = "EC2 key pair name for SSH access"
  type        = string
  default     = null
}

variable "remote_access_security_group_id" {
  description = "Security group allowed to access worker nodes"
  type        = string
  default     = null
}

