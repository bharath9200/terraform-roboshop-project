module "backend" {
    source = "git::https://github.com/bharath9200/terraform-roboshop-backend-module.git?ref=main"
    for_each = var.products
    products = each.key
    listener_priority = each.value
    domain_name = var.domain_name
    project       = var.project
    env = var.env
    user_name = var.user_name
    password = var.password
    zone_id = var.zone_id
    instance_type = var.instance_type
    app_version = var.app_version

}