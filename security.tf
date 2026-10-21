resource "aws_security_group" "security-lab-ssm" {
  name        = "security-lab-ssm"
  description = "Allow tls outbound traffic for SSM"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "security-lab-ssm"
  }
}

resource "aws_vpc_security_group_egress_rule" "security-lab-ssm_ipv4" {
  description       = "Allow outbound HTTPS for SSM connectivity"
  security_group_id = aws_security_group.security-lab-ssm.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}