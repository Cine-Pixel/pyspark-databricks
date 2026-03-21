terraform {
  required_providers {
    databricks = {
      source  = "databricks/databricks"
      version = "~> 1.40"
    }
  }
}

provider "databricks" {
  host  = var.databricks_host
  token = var.databricks_token
}

########################################################
# Catalog
########################################################

data "databricks_catalog" "catalog" {
  name = var.catalog_name
}

########################################################
# Schema
########################################################

resource "databricks_schema" "schema" {
  name         = var.schema_name
  catalog_name = data.databricks_catalog.catalog.name
}

##################################################
# Create volume
##################################################

resource "databricks_volume" "volume" {
  name         = "csv_volume"
  catalog_name = data.databricks_catalog.catalog.name
  schema_name  = databricks_schema.schema.name
  volume_type  = "MANAGED"
}

##################################################
# Upload CSV to volume
##################################################

resource "databricks_file" "csv_upload" {
  source = "${path.module}/data/sample.csv"

  path = "/Volumes/${data.databricks_catalog.catalog.name}/${databricks_schema.schema.name}/${databricks_volume.volume.name}/sample.csv"
}

########################################################
# Upload Pipeline Notebook
########################################################

resource "databricks_workspace_file" "pipeline_code" {
  path = "${var.terraform_pipline_root}/transformations/pipeline.py"

  content_base64 = base64encode(file("${path.module}/pipelines/pipeline.py"))
}

########################################################
# Delta Live Tables Pipeline
########################################################

resource "databricks_pipeline" "csv_pipeline" {
  name    = "terraform_csv_pipeline"
  catalog = data.databricks_catalog.catalog.name
  schema  = databricks_schema.schema.name
  root_path = var.terraform_pipline_root

  serverless = true

  library {
    file {
      path = databricks_workspace_file.pipeline_code.path
    }
  }

  configuration = {
    source_path = "/Volumes/${data.databricks_catalog.catalog.name}/${databricks_schema.schema.name}/${databricks_volume.volume.name}/sample.csv"
  }
}
