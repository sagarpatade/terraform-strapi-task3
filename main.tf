module "strapi_module" {
  source = "./modules/strapi-server"

  # Inputs
  ami_id   = "ami-04b70fa74e45c3917" # Ubuntu 24.04 (US-East-1)
  key_name = "my-terraform-key"
}

output "final_ip" {
  value = module.strapi_module.public_ip
}