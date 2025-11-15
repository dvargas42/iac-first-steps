terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = ">= 1.2"
}

provider "aws" {
    profile = "default"
  region = "us-east-2"
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"] # Canonical
}


resource "aws_instance" "app_server" {
  ami           = "ami-0f5fcdfbd140e4ab7"
  instance_type = "t3.micro"
  key_name      = "iac-ohio"
  user_data    =  <<-EOF
	#!/bin/bash
	cd /home/ubuntu
	echo "<h1>Hello, World3</h1>" > index.html
	nohup busybox httpd -f -p 8080 &
	EOF
  tags = {
    Name = "teste-aws2"
  }
}