resource "aws_instance" "app" {
  count                  = var.app_count
  ami                    = data.aws_ami.al2023.id
  instance_type          = var.instance_type
  subnet_id              = data.aws_subnets.default.ids[count.index % length(data.aws_subnets.default.ids)]
  vpc_security_group_ids = [aws_security_group.app.id]
  user_data              = file("${path.module}/user-data.sh")

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name    = "${var.project}-app-${count.index + 1}"
    Project = var.project
  }
}
