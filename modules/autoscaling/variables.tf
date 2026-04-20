variable "subnets" {
  type = list(string)
}

variable "ami" {}
variable "instance_type" {}
variable "key_name" {}

variable "target_group_arn" {}