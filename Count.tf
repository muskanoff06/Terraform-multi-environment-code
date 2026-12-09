
resource "aws_instance" "my_instance" {
ami = "12345"
instance_type='t2-micro'
count = 5   #Always start with 0 so 4 instance will be created
tags = {
  Name = "Instance ${count.index}"  #To give diffent name to all 5 instances 
}
}

