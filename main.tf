terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
  required_version = ">=1.2"
  }

  provider "aws" {
    region = "us-east-1"
    default_tags {
        tags = {
            Enviroment = "dev"
            project = " my-app"
        }
    }
  }

resource "aws_instance" "server" {
    ami = "ami-0c3389a4fa5bddaad"
    instance_type = "t3.micro"
    tags = {
        Name = "my-server"
    }  
}


