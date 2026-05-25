# The AWS provider configuration centralizes the default region for this starter
# repository. ap-southeast-1 is Singapore, a common production-ready AWS region
# for teams operating in South and Southeast Asia.
provider "aws" {
  region = "ap-southeast-1"
}
