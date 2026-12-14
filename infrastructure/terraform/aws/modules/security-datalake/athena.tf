# Athena Database to organize our log tables (CloudTrail, VPC Flow, etc.)
resource "aws_athena_database" "security_db" {
  name   = "soc_security_db"
  bucket = aws_s3_bucket.datalake.id
}

# Athena Workgroup with cost guardrails (limits data scanned per query)
resource "aws_athena_workgroup" "security_workgroup" {
  name = "soc-security-workgroup"

  configuration {
    result_configuration {
      output_location = "s3://\/athena-results/"
    }

    enforce_workgroup_configuration = true
    bytes_scanned_cutoff_per_query  = 1073741824 # 1 GB limit per query (Free tier protection!)
  }
}
