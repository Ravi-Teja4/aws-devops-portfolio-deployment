resource "aws_ecr_repository" "app_repo" {
  name                 = var.repository_name
  image_scanning_configuration {
    scan_on_push = var.image_scan_on_push
  }

  tags = var.tags
}
