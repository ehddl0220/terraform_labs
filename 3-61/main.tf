variable "members" {
  type = map(object({
    role = string
  }))
  default = {
    ab = {role = "member", group = "dev"}
  }
}