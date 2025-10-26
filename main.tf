module "vpc" {
  source             = "./modules/vpc"
  vpc_name           = "my-vpc"
  cidr_block         = "10.0.0.0/16"
  public_subnets     = ["10.0.1.0/24", "10.0.2.0/24"]
  availability_zones = ["us-east-1a", "us-east-1b"]
}
module "alb" {
  source            = "./modules/alb"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  instance_ids      = aws_instance.app[*].id  # <-- passes a list of all instance IDs
  instance_count    = 2
}


module "ec2" {
  source            = "./modules/ec2"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  instance_count    = 2
  ami_id            = "ami-0360c520857e3138f"
  instance_type     = "t2.micro"
  key_name          = "Portfolio-Deployment.pem"
  alb_sg_id         = module.alb.alb_sg_id   # <-- pass ALB SG ID here
  alb_target_group_arn = module.alb.alb_target_group_arn
}




# Route53 DNS Configuration
module "route53" {
  source         = "./modules/route53"
  domain_name    = "devopswithravi.xyz"
  hosted_zone_id = var.hosted_zone_id
  alb_dns_name   = module.alb.alb_dns_name
  alb_zone_id    = module.alb.alb_zone_id
}

# Certificate Manager (ACM)
module "acm" {
  source               = "./modules/acm"
  domain_name          = "example.com"
  validation_method    = "DNS"
  route53_zone_id      = module.route53.route53_zone_id
  alb_arn              = module.alb.alb_arn
  alb_target_group_arn = module.alb.alb_target_group_arn
}


# RDS (MySQL)
module "rds" {
  source            = "./modules/rds"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
}

# Elastic Container Registry (ECR)
module "ecr" {
  source          = "./modules/ecr"
  repository_name = "portfolio-repo"
}

# Simple Notification Service (SNS)
module "sns" {
  source            = "./modules/sns"
  sns_topic_name    = "portfolio-notifications"
  sms_subscriptions = ["+916303275377"]
}

# CloudWatch Monitoring
module "cloudwatch" {
  source            = "./modules/cloudwatch"
  ec2_instance_ids  = module.ec2.instance_ids
  rds_instance_id   = module.rds.instance_id
  cpu_threshold     = 80
  alarm_name_prefix = "Portfolio"
}

# Create HTTPS listener (root level) using outputs from alb and acm
resource "aws_lb_listener" "https_listener" {
  load_balancer_arn = module.alb.alb_arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = module.acm.certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = module.alb.alb_target_group_arn
  }
}
resource "aws_security_group" "ec2_sg" {
  name        = "ec2-sg"
  description = "Security group for EC2 instances"
  vpc_id      = var.vpc_id

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.ec2_sg.id]
  }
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



# Register EC2 instances with ALB target group
#resource "aws_lb_target_group_attachment" "app" {
  #count            = var.instance_count
  #target_group_arn = var.alb_target_group_arn
  #target_id        = aws_instance.app[count.index].id
  #port             = 80
#}
