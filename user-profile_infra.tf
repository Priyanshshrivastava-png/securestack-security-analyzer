resource "aws_db_instance" "user_database" {
  identifier          = "user-profile-db"
  engine              = "mysql"
  instance_class      = "db.t3.micro"
  publicly_accessible = true
  storage_encrypted   = false
}

resource "aws_s3_bucket" "public_storage" {
  bucket = "securestack-customer-data"
  acl    = "public-read"
}
