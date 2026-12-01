resource "local_file" "abc" {
  content = "abc123"
  filename = "${path.module}/abc.txt"
}

output "file_id" {
    value = local_file.abc.id
}

output "file_abspath" {
    value = abspath(local_file.abc.filename)
#    value = "${path.module}" # file_abspath = "."
#    value = "${local_file.abc.filename}" # file_abspath = "./abc.txt"
#    value = abspath("") # file_abspath = "D:/terraform_labs/3-49"
}