env_name = "dev"
vpc_cidr = "10.0.0.0/16"
public_subnet_count = 3
private_subnet_count = 3
rds_db_username = "admin"
rds_db_parameter_name = "rds_db_password"
instance_type = "t3.micro"
desired_capacity = 1
max_size = 1
min_size = 1
jar_file_name = "datastore-0.0.7.jar"
rds_sg_ingress_rules = {
  "rule1" = {
    description = "Allow MySQL access from VPC"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
    }
}
slack_web_hook_url    = "https://hooks.slack.com/services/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"
fe_instance_type      = "t3.medium"
origin_id                        = "fe-web"
default_behavior_allowed_methods = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
default_behavior_cached_methods  = ["GET", "HEAD"]
default_behavior_forwarded_values_header = ["Origin", "Sec-WebSocket-Key", "Sec-WebSocket-Version", "Host", "Sec-WebSocket-Extensions"]
