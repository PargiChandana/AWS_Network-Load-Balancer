#######################################
# EC2 Instances
#######################################
resource "aws_instance" "web1" {
  ami           = "ami-0f5ee92e2d63afc18"
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public1.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  tags = {
    Name = "web1"
  }

  user_data = <<-EOF
  #!/bin/bash
  sudo apt update -y
  sudo apt install -y apache2
  sudo systemctl start apache2
  echo "<h1>Welcome to Web Server 1</h1>" > /var/www/html/index.html
EOF
}

resource "aws_instance" "web2" {
  ami           = "ami-0f5ee92e2d63afc18"
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public2.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  tags = {
    Name = "web2"
  }

  user_data = <<-EOF
  #!/bin/bash
  sudo apt update -y
  sudo apt install -y apache2
  sudo systemctl start apache2
  echo "<h1>Welcome to Web Server 2</h1>" > /var/www/html/index.html
EOF
}