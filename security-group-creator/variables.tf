
#############
# Module Vars
#############

variable "vpc_id" {
  type = string
}

variable "sgrp_name" {
  type = string
}

variable "sgrp_description" {
  type = string
}

variable "ingress_rules" {
  description = "list of rules in the format [protocol, from_port, to_port, dest, description]"
  type        = list(list(string))
}

variable "egress_rules" {
  description = "list of rules in the format [protocol, from_port, to_port, dest, description]"
  type        = list(list(string))
}
