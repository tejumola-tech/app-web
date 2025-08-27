Automating  AWS Infrastructure with Terraform.
This project deploy VPC, SUBNET, INTERNET GATEWAY, ROUTE TABLE, ASSOCIATION ROUTE, 
Then the creation of EC2 instance,  with ubuntu T2-micro , KEY-pair attached with security group. Networking from VPC created. Using Public subnet to hold the server.
The VPC CIDR 
•  VPC 10.10.0.0/16 with public (10.10.1.0/24)(10.10.2.0/24) and private (10.10.3.0/24)(10.10.4.0/24) subnets
•  IGW, route table + association
•  ALB (HTTP :80), ASG of Ubuntu t2.micro instances (in the PRIVATE subnet per your note), Apache/Nginx installed via user data
ASG, autoscaling group template to deploy  scalable application 
•  CloudWatch CPU alarms wired to scale in/out policies + SNS email alerts
Terraform:
The configuration consist of , Provider.tf. VPC.tf for networking that include , subnet, internet gateway, route table and Nat gateway. ALB.tf , ASG.tf for application load balancer and Auto-scaling group.
•  CloudWatch Alarms (CPU) wired to SNS notifications (email)
•  Security Groups, Key Pair, User data installs nginx and serves a test page
