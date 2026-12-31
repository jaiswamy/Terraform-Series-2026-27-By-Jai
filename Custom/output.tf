output "public_ec2_ip" {
    value = aws_instance.server25.public_ip
}

output "private_ec2_ip" {
    value = aws_instance.pvt_server25.private_ip
}