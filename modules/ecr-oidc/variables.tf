variable "name" {
  type = string
}

variable "github_owner" {
  type = string
}

variable "allowed_github_repos" {
  type = list(string)
}

variable "repositories" {
  type = list(string)
}

variable "keep_tagged_count" {
  type    = number
  default = 5
}

variable "tags" {
  type    = map(string)
  default = {}
}
