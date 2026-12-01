variable "members" {
  type = map(object({
    role = string
  }))
  default = {
    ab = {role = "member", group = "dev"}
    cd = {role = "admin", group = "ops"}
    ef = {role = "member"}
  }
}

output "output_name" {
  value = var.members
}