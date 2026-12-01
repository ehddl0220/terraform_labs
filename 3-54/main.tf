resource "local_file" "abc" {
  for_each = {
    a = "content a" 
    b = "content b"
  }
# local_file.abc["a"]
# local_file.abc["a"].content

  content = each.value
  filename = "${path.module}/${each.key}.txt"
}
