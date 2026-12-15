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

variable "consul_server_ip" {
  type    = string
  default = "35.92.72.191:8500"
}

locals {
  app_name = "Prometheus"
}

source "amazon-ebs" "prometheus" {
  ami_name      = "packer-${local.app_name}"
  instance_type = "t2.micro"
  region        = "us-west-2"
  source_ami    = "${var.ami_id}"
  ssh_username  = "ubuntu"
  tags = {
    Env  = "DEMO"
    Name = "${local.app_name}"
  }
}

build {
  sources = ["source.amazon-ebs.prometheus"]

  provisioner "ansible" {
    playbook_file   = "../ansible/prometheus.yml"
    extra_arguments = ["--extra-vars", "consul_server_address=${var.consul_server_ip}"]
  }
}
