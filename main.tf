############################
#   VPC MODULE
############################
module "vpc" {
  source              = "./modules/vpc"
  vpc_name            = "portfolio-vpc"
  vpc_cidr_block      = "10.0.0.0/16"
  public_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24"]
  availability_zones  = ["us-east-1a", "us-east-1b"]
}

############################
#   ALB MODULE
############################
module "alb" {
  source            = "./modules/alb"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  instance_count    = 2
  instance_ids      = module.ec2.instance_ids
}

############################
#   EC2 MODULE
############################
module "ec2" {
  source               = "./modules/ec2"
  vpc_id               = module.vpc.vpc_id
  public_subnet_ids    = module.vpc.public_subnet_ids
  ami_id               = "ami-0360c520857e3138f"
  instance_type        = "t2.micro"
  key_name             = "Portfolio-Deployment"
  instance_count       = 2
  alb_target_group_arn = module.alb.alb_target_group_arn
  alb_sg_id            = module.alb.alb_sg_id
}

############################
#   ROUTE53 MODULE
############################
module "route53" {
  source         = "./modules/route53"
  domain_name    = "devopswithravi.xyz"
  hosted_zone_id = var.hosted_zone_id
  alb_dns_name   = module.alb.alb_dns_name
  alb_zone_id    = module.alb.alb_zone_id
}

############################
#   ACM MODULE
############################
module "acm" {
  source               = "./modules/acm"
  domain_name          = "devopswithravi.xyz"
  validation_method    = "DNS"
  route53_zone_id      = module.route53.route53_zone_id
  alb_arn              = module.alb.alb_arn
  alb_target_group_arn = module.alb.alb_target_group_arn
}

############################
#   RDS MODULE
############################
module "rds" {
  source            = "./modules/rds"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
}

############################
#   ECR MODULE
############################
module "ecr" {
  source          = "./modules/ecr"
  repository_name = "portfolio-repo"
}

############################
#   SNS MODULE
############################
module "sns" {
  source            = "./modules/sns"
  sns_topic_name    = "portfolio-notifications"
  sms_subscriptions = ["+916303275377"]
}

############################
#   CLOUDWATCH MODULE
############################
module "cloudwatch" {
  source            = "./modules/cloudwatch"
  ec2_instance_ids  = module.ec2.instance_ids
  rds_instance_id   = module.rds.instance_id
  cpu_threshold     = 80
  alarm_name_prefix = "Portfolio"
}

############################
#   HTTPS LISTENER (ALB + ACM)
############################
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

############################
#   SECURITY GROUP (OPTIONAL ROOT LEVEL)
############################
resource "aws_security_group" "ec2_sg" {
  name        = "ec2-sg"
  description = "Security group for EC2 instances"
  vpc_id      = module.vpc.vpc_id

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [module.alb.alb_sg_id] # Allow traffic from ALB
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

############################
#   ATTACH EC2 TO ALB TARGET GROUP
############################
resource "aws_lb_target_group_attachment" "ec2_attach" {
  count            = length(module.ec2.instance_ids)
  target_group_arn = module.alb.alb_target_group_arn
  target_id        = module.ec2.instance_ids[count.index]
  port             = 80
}
