# Call our security data lake module (the S3 bucket + Athena setup)
module "security_datalake" {
  source = "./modules/security-datalake"
}
