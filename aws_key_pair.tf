# Key pair for EC2 instances
resource "aws_key_pair" "demo_key" {
  count = var.public_key != "" ? 1 : 0

  key_name   = "${var.project_name}-key"
  public_key = var.public_key
}
