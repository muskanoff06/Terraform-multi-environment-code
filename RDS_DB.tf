# Create rds db using terraform

resource "aws_db_instance" "myrds" {
  engine = "mysql"
  engine_version = "8.0.27"
  allocated_storage = 20
  storage_type = "gp2"
  identifier = "mydb"
  username = "admin"
  password = "password!123"
  publicly_accessible = true
  skip_final_snapshot = true
  tags = {
    Name = "myrdsdb"
  }
}
