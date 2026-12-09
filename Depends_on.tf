#Here bucket will create first after that instance will create

resource "aws_instances" "my_instance" {
ami = ""
instance_type = "t2.micro"
depends_on = [
  aws_s3_bucket.s3_bucket
]
}

resource "aws_s3_bucket" "s3_bucket" {
    bucket = "mybucketname"
}
