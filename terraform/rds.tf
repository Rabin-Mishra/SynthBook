# Subnet Group for RDS
resource "aws_db_subnet_group" "synthbook_db_subnets" {
  name       = "${var.environment}-synthbook-db-subnet-group"
  subnet_ids = [aws_subnet.public_subnet_1.id, aws_subnet.public_subnet_2.id]

  tags = {
    Name = "${var.environment}-synthbook-db-subnet-group"
  }
}

# Managed RDS PostgreSQL Instance
resource "aws_db_instance" "synthbook_rds" {
  identifier             = "${var.environment}-synthbook-db"
  allocated_storage      = 20
  max_allocated_storage  = 50
  engine                 = "postgres"
  engine_version         = "16.1"
  instance_class         = "db.t4g.micro"
  db_name                = var.db_name
  username               = var.db_username
  password               = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.synthbook_db_subnets.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  skip_final_snapshot    = true
  publicly_accessible    = false

  tags = {
    Name = "${var.environment}-synthbook-postgres-db"
  }
}
