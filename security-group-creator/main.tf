locals {
  ingress_rule_set = { for r in var.ingress_rules : "${r[0]}_${r[1]}_${r[2]}_${r[3]}" => {
    protocol    = r[0],
    from_port   = r[1],
    to_port     = r[2],
    dest        = r[3],
    description = r[4]
  } }

  egress_rule_set = { for r in var.egress_rules : "${r[0]}_${r[1]}_${r[2]}_${r[3]}" => {
    protocol    = r[0],
    from_port   = r[1],
    to_port     = r[2],
    dest        = r[3],
    description = r[4]
  } }
}

resource "aws_security_group" "sgrp" {
  name        = var.sgrp_name
  description = var.sgrp_description
  vpc_id      = var.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "ingress_rules" {
  for_each          = local.ingress_rule_set
  security_group_id = aws_security_group.sgrp.id

  ip_protocol = each.value.protocol
  cidr_ipv4   = each.value.dest
  from_port   = each.value.from_port
  to_port     = each.value.to_port
  description = each.value.description
}

resource "aws_vpc_security_group_egress_rule" "egress_rules" {
  for_each          = local.egress_rule_set
  security_group_id = aws_security_group.sgrp.id

  ip_protocol = each.value.protocol
  cidr_ipv4   = each.value.dest
  from_port   = each.value.from_port
  to_port     = each.value.to_port
  description = each.value.description
}
