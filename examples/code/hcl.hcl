# comment
// comment
/* block comment */
variable "region" {
  type    = string
  default = "us-east-1"
}

locals {
  names = ["a", "b", "c"]
  tags  = { env = "prod", team = "core" }
}

resource "aws_instance" "web" {
  count         = var.enabled ? 3 : 0
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  user_data     = <<-EOT
    #!/bin/bash
    echo "Hello ${var.region}"
  EOT

  dynamic "ebs_block_device" {
    for_each = local.names
    content {
      device_name = "/dev/sd${ebs_block_device.value}"
    }
  }

  tags = merge(local.tags, { Name = "web-${count.index}" })
}

output "ips" {
  value = [for i in aws_instance.web : upper(i.public_ip)]
}
