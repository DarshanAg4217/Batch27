output "public_ip"{
    value = aws_instance.ec2-practice.public_ip
}

output "private_ip"{
    value = aws_instance.ec2-practice.private_ip
}