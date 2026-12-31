resource "aws_vpc" "myvpc4" {
    cidr_block = var.vpc_cidr
    tags = {
        Name = "myvpc4"
    }
}

resource "aws_subnet" "pub_sn4" {
    tags = {
        Name = "pub_sn4"
    }
    vpc_id = aws_vpc.myvpc4.id
    availability_zone = var.sn_az
    cidr_block = var.sn_cidr
}

resource "aws_subnet" "pvt_sn4" {
    tags = {
        Name = "pvt_sn4"
    }
    vpc_id = aws_vpc.myvpc4.id
    availability_zone = var.sn_az
    cidr_block = var.pvt_sn_cidr
}

resource "aws_internet_gateway" "ig4" {
    tags = {
        Name = "ig4"
    }
    vpc_id = aws_vpc.myvpc4.id
}

resource "aws_nat_gateway" "ng4" {
    availability_mode = "regional"
    vpc_id = aws_vpc.myvpc4.id 
    tags = {
        Name = "ng4"
    }
}

resource "aws_route_table" "rt2" {
    tags = {
        Name = "rt2"
    }
    vpc_id = aws_vpc.myvpc4.id
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.ng4.id
    }
}

resource "aws_route_table_association" "rt2" {
    subnet_id = aws_subnet.pvt_sn4.id
    route_table_id = aws_route_table.rt2.id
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

resource "aws_security_group" "pvt_sg" {
    tags = {
        Name = "pvt_sg"
    }
    vpc_id = aws_vpc.myvpc4.id

    ingress {
        from_port = "22"
        to_port = "22"
        protocol = "tcp"
        security_groups = [aws_security_group.pub_sg.id]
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
    public_key = var.pub_key
}

resource "aws_key_pair" "pvt_ec2_key" {
    key_name = "pvt_ec2_key"
    public_key = var.pvt_ec2_key
}

resource "aws_instance" "server25" {
    tags = {
        Name = "server25"
    }
    ami = var.ami
    instance_type = var.instance_type
    key_name = "merry5"
    subnet_id = aws_subnet.pub_sn4.id
    associate_public_ip_address = var.pub_ip
    vpc_security_group_ids =  [aws_security_group.pub_sg.id]
}

resource "aws_instance" "pvt_server" {
    tags = {
        Name = "pvt_server"
    }
    ami = var.ami
    instance_type = var.instance_type
    key_name = "pvt_ec2_key"
    subnet_id = aws_subnet.pvt_sn4.id
    associate_public_ip_address = var.pvt_ec2_ip
    vpc_security_group_ids = [aws_security_group.pvt_sg.id]
}