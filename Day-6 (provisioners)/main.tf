resource "aws_vpc" "myvpc4" {
    cidr_block = "10.0.0.0/24"
    tags = {
        Name = "myvpc4"
    }
}

resource "aws_subnet" "pub_sn4" {
    tags = {
        Name = "pub_sn4"
    }
    vpc_id = aws_vpc.myvpc4.id
    availability_zone = "ap-southeast-2a"
    cidr_block = "10.0.0.0/28"
}

resource "aws_internet_gateway" "ig4" {
    tags = {
        Name = "ig4"
    }
    vpc_id = aws_vpc.myvpc4.id
}

resource "aws_route_table" "rt1" {
    vpc_id = aws_vpc.myvpc4.id
    tags = {
        Name = "rt1"
    }
    route {
        gateway_id = aws_internet_gateway.ig4.id
        cidr_block = "0.0.0.0/0"
    }
}

resource "aws_route_table_association" "rt1" {
    subnet_id = aws_subnet.pub_sn4.id
    route_table_id = aws_route_table.rt1.id
}

resource "aws_security_group" "pub_sg" {
    tags = {
        Name = "pub_sg"
    }
    vpc_id = aws_vpc.myvpc4.id

    ingress {
        from_port = "22"
        to_port = "22"
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port = "80"
        to_port = "80"
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

# you have to create key in Gitbash using "ssh-keygen"

resource "aws_key_pair" "merry5" {
    key_name = "merry5"
    public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAsSxl4x13CMPDMaJl0cMObElIVVqLMlC5lsnmPNubci VYTURRINSTALL@VTR2024002"
}

resource "aws_instance" "server25" {
    tags = {
        Name = "server25"
    }
    ami = "ami-0b987af074c2b722b"
    instance_type = "t3.small"
    key_name = "merry5"
    subnet_id = aws_subnet.pub_sn4.id
    associate_public_ip_address = true
    vpc_security_group_ids = [aws_security_group.pub_sg.id]

connection {
    type = "ssh"
    user = "ubuntu"
    private_key = file("./merry5")
    host = self.public_ip
}

provisioner "local-exec" {
    command = "touch file500"
}

provisioner "remote-exec" {
    inline = [
        "sudo apt update && sudo apt install nginx -y",
        "echo hello from aws >> file200"
    ]
}

# File provisioner to copy a file from local to the remote EC2 instance
provisioner "file" {
    source      = "./index.html"  # Replace with the path to your local file
    destination = "/tmp/index.html"  # Replace with the path on the remote instance
}
  
# remote execution process 
provisioner "remote-exec" {
    inline = [
        "sudo cp -r /tmp/index.html /var/www/html/index.html",
        "sudo systemctl restart nginx"
    ]
}
}