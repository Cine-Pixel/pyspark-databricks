variable "databricks_host" {
  description = "Databricks workspace URL"
}

variable "databricks_token" {
  description = "Databricks personal access token"
  sensitive   = true
}

variable "catalog_name" {
  default = "gau"
}

variable "schema_name" {
  default = "base"
}

variable "terraform_pipline_root" {
  default = "/Users/iliko.umphriani@gau.edu.ge/gau/pipelines/terraform_csv_pipeline"
}