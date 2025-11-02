provider "aws" {
  region  = "us-east-1"
  profile = "gayatri"
}

variable "instances" {
  type = map(string)
  default = {
    "gayatri-web1" = "t2.micro"
    "gayatri-web2" = "t3.micro"
    "gayatri-web3" = "t2.small"
  }
}

resource "aws_instance" "web" {
  for_each = var.instances

  ami           = "ami-0bdd88bd06d16ba03"
  instance_type = each.value

  tags = {
    Name = each.key
  }
}

