variable "location" {
  description = "Azure region for the state storage."
  type        = string
  default     = "northcentralus"
}

variable "tags" {
  description = "Tags applied to every bootstrap resource."
  type        = map(string)
  default = {
    env         = "lab"
    owner       = "andre-soler"
    cost-center = "platform"
    app         = "landing-zone"
  }
}
