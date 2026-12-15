packer {
  required_plugins {
    amazon = {
      version = ">= 1.2.8"
      source  = "github.com/hashicorp/amazon"
    }
    ansible = {
      version = ">= 1.1.1"
      source  = "github.com/hashicorp/ansible"
    }
  }
}

variable "ami_id" {
  type    = string
  default = "ami-0735c191cf914754d"
}

locals {
  app_name = "grafana"
}

source "amazon-ebs" "grafana" {
  ami_name      = "packer-${local.app_name}"
  instance_type = "t2.micro"
  region        = "us-west-2"
  source_ami    = "${var.ami_id}"
  ssh_username  = "ubuntu"
  tags = {
    Env  = "dev"
    Name = "${local.app_name}"
  }
}

build {
  sources = ["source.amazon-ebs.grafana"]

  provisioner "ansible" {
    playbook_file = "../ansible/grafana.yml"
  }
}
