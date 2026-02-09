resource "aws_key_pair" "openvpnas" {
  key_name   = "openvpnas"
  public_key = file("C:\\users\\udays\\downloads\\vpn.pub")
}

resource "aws_instance" "openvpn" {
  ami                    = data.aws_ami.openvpn.id # This is our devops-practice AMI ID
  vpc_security_group_ids = [data.aws_ssm_parameter.vpn_sg_id.value]
  key_name = aws_key_pair.openvpnas.key_name
  instance_type          = "t3.micro"
  subnet_id     = local.public_subnet_ids
  tags = merge(
    var.common_tags,
    {
        Name = "${var.project_name}-${var.environment}-vpn"
    }
  )
}


output "vpn_ip" {
  value       = aws_instance.openvpn.public_ip
}