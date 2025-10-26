# Security Group for EC2
resource "aws_security_group" "ec2_sg" {
  name        = "ec2-sg"
  description = "Security group for EC2 instances"
  vpc_id      = var.vpc_id

  # Allow HTTP from ALB
  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp" # ALB SG
  }

  # Allow SSH from anywhere (optional, restrict in production)
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "EC2-SG"
  }
}

resource "aws_instance" "app" {
  count         = 2
  ami           = "ami-0360c520857e3138f" # example AMI for us-east-1
  instance_type = "t2.micro"
  subnet_id     = element(module.vpc.public_subnet_ids, count.index)
  key_name      = "Portfolio-Deployment.pem"
  vpc_security_group_ids = [module.ec2.ec2_sg_id] # or your EC2 SG ID

  tags = {
    Name = "App-EC2-${count.index + 1}"
  }
}


# Register EC2 instances with ALB target group
resource "aws_lb_target_group_attachment" "app" {
  count            = var.instance_count
  target_group_arn = var.alb_target_group_arn
  target_id        = aws_instance.app[count.index].id
  port             = 80
}
