variable "project_name" {
    default = "expense"
}

variable "environment" {
    default = "dev"
}

variable "common_tags" {
    default = {
        Project = "expense"
        Environment = "dev"
        Terraform = "true"
    }
}


variable "zone_id"{

    default = "Z0345925MDHT2JDZEXQ7"
}

variable "domain_name" {
    default = "udayops.online"
}