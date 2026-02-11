resource "aws_instance" "nginxserver" {
  ami = "ami-0b6c6ebed2801a5cb"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.ngnins_sg.id]
  associate_public_ip_address = true

  user_data = <<-EOF
      #!/bin/bash
      sudo apt update
      sudo apt install nginx -y
      sudo systemctl start nginx
  

  EOF

  tags ={
    Name = "Nginx server"
  }
}