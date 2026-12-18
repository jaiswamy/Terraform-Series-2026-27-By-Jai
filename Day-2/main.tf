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

resource "aws_instance" "server4" {
    tags = {
        Name = "server4"
    }
    ami = "ami-0b987af074c2b722b"
    instance_type = "t3.micro"
    key_name = "3t-pub"
    subnet_id = aws_subnet.pub_sn4.id
    associate_public_ip_address = true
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




