output "mysql_sg_id"{


    value = module.mysql_sg.sg_id
}

output "backend_sg_id"{


    value = module.backend_sg.sg_id
}


output "frontend_sg_id"{


    value = module.frontend_sg.sg_id
}
