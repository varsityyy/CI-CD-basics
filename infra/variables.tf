variable "page_heading" {
  description = "Main heading shown on the demo HTML page"
  type        = string
  default     = "Hello from a Terraform variable"
}

variable "page_paragraph" {
  description = "Paragraph text shown on the demo HTML page"
  type        = string
  default     = "This text was passed into the HTML using Terraform variables."
}