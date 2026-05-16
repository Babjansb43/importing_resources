data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.main.id
  count      = length(var.public_subnets)
  cidr_block = var.public_subnets[count.index].cidr_block
  availability_zone = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "Public-subnet-${count.index}"
  }
}

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.main.id
  count      = length(var.private_subnets)
  cidr_block = var.private_subnets[count.index].cidr_block
  availability_zone = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = false

  tags = {
    Name = "Private-subnet-${count.index}"
  }
}

variable "public_subnets" {
 type    = list(object({
 cidr_block = string
 }))
 default = [{
   cidr_block = "10.0.1.0/24"
 },
 {
   cidr_block = "10.0.2.0/24"
 },
 {
   cidr_block = "10.0.3.0/24"
 }
 ]
}

variable "private_subnets" {
 type    = list(object({
   cidr_block = string
 }))
 default = [{
   cidr_block = "10.0.4.0/24"
 },
 {
   cidr_block = "10.0.5.0/24"
 },
 {
   cidr_block = "10.0.6.0/24"
 }
 ]
}