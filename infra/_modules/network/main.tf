locals {
  protocols = {
    all    = "all"
    icmp   = "1"
    icmpv6 = "58"
    tcp    = "6"
  }
}

resource "oci_core_vcn" "vcn" {
  compartment_id = var.compartment_id
  display_name   = "vcn"
  cidr_blocks    = var.vcn_cidr_blocks
  is_ipv6enabled = true
}

resource "oci_core_security_list" "base" {
  compartment_id = var.compartment_id
  display_name   = "base"
  vcn_id         = oci_core_vcn.vcn.id

  egress_security_rules {
    description = "Internet"
    protocol    = local.protocols["all"]
    destination = "0.0.0.0/0"
  }

  egress_security_rules {
    description = "Internet IPv6"
    protocol    = local.protocols["all"]
    destination = "::/0"
  }

  dynamic "ingress_security_rules" {
    for_each = {
      HTTP         = { port = 80, source = "0.0.0.0/0" }
      HTTPS        = { port = 443, source = "0.0.0.0/0" }
      SSH          = { port = 22, source = "0.0.0.0/0" }
      "HTTP IPv6"  = { port = 80, source = "::/0" }
      "HTTPS IPv6" = { port = 443, source = "::/0" }
      "SSH IPv6"   = { port = 22, source = "::/0" }
    }

    content {
      description = ingress_security_rules.key
      protocol    = local.protocols["tcp"]
      source      = ingress_security_rules.value.source

      tcp_options {
        source_port_range {
          min = 1
          max = 65535
        }

        min = ingress_security_rules.value.port
        max = ingress_security_rules.value.port
      }
    }
  }

  ingress_security_rules {
    description = "IPv4 Ping"
    protocol    = local.protocols["icmp"]
    source      = "0.0.0.0/0"

    icmp_options {
      type = 8
      code = 0
    }
  }

  ingress_security_rules {
    description = "IPv6 Path MTU Discovery"
    protocol    = local.protocols["icmpv6"]
    source      = "::/0"

    icmp_options {
      type = 2
      code = 0
    }
  }
}

resource "oci_core_subnet" "subnet" {
  compartment_id = var.compartment_id
  display_name   = "subnet"
  cidr_block     = var.subnet_cidr_block
  ipv6cidr_block = cidrsubnet(oci_core_vcn.vcn.ipv6cidr_blocks[0], 8, 0)
  route_table_id = oci_core_vcn.vcn.default_route_table_id
  vcn_id         = oci_core_vcn.vcn.id

  security_list_ids = [
    oci_core_security_list.base.id
  ]
}

resource "oci_core_internet_gateway" "internet_gateway" {
  compartment_id = var.compartment_id
  display_name   = "internet-gateway"
  vcn_id         = oci_core_vcn.vcn.id
}

resource "oci_core_default_route_table" "default_route_table" {
  manage_default_resource_id = oci_core_vcn.vcn.default_route_table_id
  route_rules {
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
    network_entity_id = oci_core_internet_gateway.internet_gateway.id
  }

  route_rules {
    destination       = "::/0"
    destination_type  = "CIDR_BLOCK"
    network_entity_id = oci_core_internet_gateway.internet_gateway.id
  }
}
