resource "aws_instance" "web" {
  ami                    = "ami-0ca4d5db4872d0c28"
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  key_name               = var.key_name
  associate_public_ip_address = true

  tags = { Name = "Terraform-EC2" }
}
