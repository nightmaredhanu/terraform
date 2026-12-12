
terraform {
  backend "s3" {
    bucket = "my-tf-demo-dm"
    key = "dev/trrraform.tfstate"
    region = "us-east-1"
    dynamodb_table = "terraform-tf-state"
    encrypt = true
    
  }
}
