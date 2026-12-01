resource "local_file" "maybe" {
  count = var.file_create ? 1 : 0
  content = var.content
  filename = "maybe.txt"
}

variable "file_create" {
  type = bool
  default = true
}

variable "content" {
    description = "파일이 생성되는 경우에 내용이 비어있는지 확인"
    type = string

    validation {
        condition = var.file_create == true ? length(var.content) > 0 : true
        error_message = "파일 내용이 비어있을 수 없습니다"
    }
}

# variable "image_id" {
#   type = string

#   validation {
#     condition = length(var.image_id) > 4
#     error_message = "over 4 plz"
#   }

#   validation {
#     condition = can(regex("^ami-", var.image_id))
#     error_message = "ami- is need"
#   }
# }
