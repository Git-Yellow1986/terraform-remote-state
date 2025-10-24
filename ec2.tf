resource "aws_security_group" "sg_group" {
    name = "Allow all SSH_22 "
    description = "Allow inbound trafic and all outbound traffic"

    # egress {} , called block
    
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1" # Everything
        cidr_blocks = ["0.0.0.0/0"]
        ipv6_cidr_blocks = ["::/0"]
    }

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"] # Allow from everyone
        ipv6_cidr_blocks = ["::/0"]
    }

    tags = {
        Name = "Allow All"
    }
}

resource "aws_instance" "my_ec2" {
    
    ami = "ami-09c813fb71547fc4f"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.sg_group.id]

    tags = {
        Name = "Terraform"
    }
}