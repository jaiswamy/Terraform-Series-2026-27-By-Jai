output "pub-ec2-ip" {
    value = aws_instance.server25.public_ip
}

output "pvt-ec2-ip" {
    value = aws_instance.pvt_server.private_ip
}