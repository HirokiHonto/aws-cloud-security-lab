data "aws_ssm_parameter" "amazon_linux" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-6.1-x86_64"
}


resource "aws_instance" "lab_instance" {
  ami                         = data.aws_ssm_parameter.amazon_linux.value
  instance_type               = "t3.micro"
  iam_instance_profile        = aws_iam_instance_profile.lab_profile.name
  vpc_security_group_ids      = [aws_security_group.security-lab-ssm.id]
  subnet_id                   = aws_subnet.main.id
  associate_public_ip_address = true

  root_block_device {
    encrypted             = true
    volume_type           = "gp3"
    delete_on_termination = true
  }

  metadata_options {
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  tags = {
    Name = "sec_lab_instance"
  }
}