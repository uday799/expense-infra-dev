module "mysql_sg"{

    source = "git::https://github.com/uday799/terraform-aws-security.git?ref=main"
    project_name = var.project_name
    environment = var.environment
    common_tags = var.common_tags
    sg_name = "mysql"
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    sg_description = "creating security group"
    

}


module "backend_sg"{

    source = "git::https://github.com/uday799/terraform-aws-security.git?ref=main"
    project_name = var.project_name
    environment = var.environment
    common_tags = var.common_tags
    sg_name = "backend"
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    sg_description = "creating security group"
    

}


module "frontend_sg"{

    source = "git::https://github.com/uday799/terraform-aws-security.git?ref=main"
    project_name = var.project_name
    environment = var.environment
    common_tags = var.common_tags
    sg_name = "frontend"
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    sg_description = "creating security group"
    

}

module "bastion_sg"{

    source = "git::https://github.com/uday799/terraform-aws-security.git?ref=main"
    project_name = var.project_name
    environment = var.environment
    common_tags = var.common_tags
    sg_name = "bastion"
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    sg_description = "creating security group"
    

}