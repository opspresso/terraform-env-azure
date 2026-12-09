variable "subscription_id" {
  description = "The Azure subscription containing both AgentOps compute resource groups."
  type        = string
  default     = "ce097188-9b76-44f9-8bbd-366ae73ade04"
}

variable "oidc_issuer" {
  description = "The OIDC issuer of the EKS cluster running the collector."
  type        = string
  default     = "https://oidc.eks.ap-northeast-2.amazonaws.com/id/285B033CBC9DD804F6A143C9D86B59F2"
}
