project_name = "linuxtips_cluster"

region = "us-east-2"

environment = "prod"

ssm_vpc = "/linuxtips_vpc/vpc/id"

ssm_public_subnets = [
  "/linuxtips_vpc/subnets/public/us-east-2a/linuxtips-public-1a",
  "/linuxtips_vpc/subnets/public/us-east-2b/linuxtips-public-1b",
  "/linuxtips_vpc/subnets/public/us-east-2c/linuxtips-public-1c"
]

ssm_private_subnets = [
  "/linuxtips_vpc/subnets/private/us-east-2a/linuxtips-private-1a",
  "/linuxtips_vpc/subnets/private/us-east-2b/linuxtips-private-1b",
  "/linuxtips_vpc/subnets/private/us-east-2c/linuxtips-private-1c"
]

ssm_pod_subnets = [
  "/linuxtips_vpc/subnets/private/us-east-2a/linuxtips-pods-1a",
  "/linuxtips_vpc/subnets/private/us-east-2b/linuxtips-pods-1b",
  "/linuxtips_vpc/subnets/private/us-east-2c/linuxtips-pods-1c"
]

## Opções K8s ##

k8s_version = "1.31"

auto_scale_option = {
  min     = 2
  max     = 3
  desired = 2
}
nodes_instance_sizes = [
  "t3.small"
]

## Karpenter Options ##

#aws ssm get-parameter --name /aws/service/eks/optimized-ami/1.31/amazon-linux-2023/x86_64/standard/recommended/image_id --region us-west-2 --query "Parameter.Value" --output text


karpenter_capacity = [
  {
    name               = "linuxtips-capacity"
    workload           = "linuxtips-workload"
    ami_family         = "AL2023"
    ami_ssm            = "/aws/service/eks/optimized-ami/1.31/amazon-linux-2023/x86_64/standard/recommended/image_id"
    instance_family    = ["t3"]
    instances_sizes    = ["small"]
    capacity_type      = ["spot", "on-demand"]
    availability_zones = ["us-east-2a", "us-east-2b", "us-east-2c"]
  },
  {
    name               = "chip-capacity"
    workload           = "chip"
    ami_family         = "Bottlerocket"
    ami_ssm            = "/aws/service/bottlerocket/aws-k8s-1.31/x86_64/latest//image_id"
    instance_family    = ["t3"]
    instances_sizes    = ["small"]
    capacity_type      = ["spot"]
    availability_zones = ["us-east-2a", "us-east-2b", "us-east-2c"]
  }
]