terraform {
  

  backend "s3" {
      bucket= "kowshik-practice-demo-remote-state-storage"
      key= "dev/terraform.tfstate"
      region= "us-east-1"
      encrypt= true
  }
}
