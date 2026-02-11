output "instance_public_ip" {
  description = "The publicIP address of EC2 instance"
  value = aws_instance.nginxserver.public_ip
}
output "instance_url" {
  description = "The URL to access the nginx server"
  value = "http://${aws_instance.nginxserver.public_ip}"
}

