module "backend" {
    source = "git::https://github.com/bharath9200/terraform-roboshop-backend-module.git?ref=main"
    for_each = var.products
    products = each.key
    listener_priority = each.value
}