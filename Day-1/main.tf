resource "aws_vpc" "myvpc" {
    cidr_block = "10.0.0.0/24"
}

resource "aws_instance" "day1" {
    ami = "ami-0b987af074c2b722b"
    instance_type = "t3.micro"
    key_name = "3t-pub"
}