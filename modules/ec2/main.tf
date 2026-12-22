resource "aws_instance" "web_server" {
  subnet_id = var.public_subnet2a_id

  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name

  associate_public_ip_address = true
  vpc_security_group_ids      = [var.public_security_group_id]

  tags = {
    Name = "Web Server"
  }

  user_data = <<-EOF
    #!/bin/bash

    set -e

    # Update packages and install Apache
    apt-get update -y
    DEBIAN_FRONTEND=noninteractive apt-get install -y apache2

    # Retrieve EC2 hostname
    HOSTNAME=$(hostname)

    # Create website
    cat > /var/www/html/index.html <<HTML
    <!DOCTYPE html>
    <html>
    <head>
        <title>EC2 Apache Server</title>
    </head>
    <body>
        <h1>Web Server from AWS EC2!</h1>
        <h2>Hostname: $HOSTNAME</h2>
        <p>Apache2 is running successfully.</p>
    </body>
    </html>
    HTML

    # Enable and start Apache
    sudo systemctl enable apache2
    sudo systemctl start apache2
  EOF
}

resource "aws_instance" "app_server" {
  subnet_id = var.private_subnet2a_id

  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name

  associate_public_ip_address = false
  vpc_security_group_ids      = [var.private_security_group_id]

  tags = {
    Name = "App Server"
  }

  user_data = <<-EOF
    #!/bin/bash

    set -e

    # Update packages and install Apache
    apt-get update -y
    DEBIAN_FRONTEND=noninteractive apt-get install -y apache2

    # Retrieve EC2 hostname
    HOSTNAME=$(hostname)

    # Create website
    cat > /var/www/html/index.html <<HTML
    <!DOCTYPE html>
    <html>
    <head>
        <title>EC2 App Server</title>
    </head>
    <body>
        <h1>App Server from AWS EC2!</h1>
        <h2>Hostname: $HOSTNAME</h2>
        <p>Apache2 is running successfully.</p>
    </body>
    </html>
    HTML

    # Enable and start Apache
    sudo systemctl enable apache2
    sudo systemctl start apache2
  EOF
}

resource "aws_instance" "app_server2" {
  subnet_id = var.private_subnet2b_id

  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name

  associate_public_ip_address = false
  vpc_security_group_ids      = [var.private_security_group_id]

  tags = {
    Name = "App Server 2"
  }

  user_data = <<-EOF
    #!/bin/bash

    set -e

    # Update packages and install Apache
    apt-get update -y
    DEBIAN_FRONTEND=noninteractive apt-get install -y apache2

    # Retrieve EC2 hostname
    HOSTNAME=$(hostname)

    # Create website
    cat > /var/www/html/index.html <<HTML
    <!DOCTYPE html>
    <html>
    <head>
        <title>EC2 App Server</title>
    </head>
    <body>
        <h1>App Server from AWS EC2 - 2!</h1>
        <h2>Hostname: $HOSTNAME</h2>
        <p>Apache2 is running successfully.</p>
    </body>
    </html>
    HTML

    # Enable and start Apache
    sudo systemctl enable apache2
    sudo systemctl start apache2
  EOF
}

# Bastion Host 

resource "aws_instance" "bastion" {
  subnet_id = var.public_subnet2b_id

  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name

  associate_public_ip_address = true
  vpc_security_group_ids      = [var.bastion_security_group_id]

  tags = {
    Name = "Bastion Host"
  }

}