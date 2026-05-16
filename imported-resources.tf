resource "aws_lb" "test" {
  name               = "dev-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb.id]
  subnets            = [for subnet in aws_subnet.public : subnet.id]

}

import {
  id = "arn:aws:elasticloadbalancing:ap-south-2:804792415765:loadbalancer/app/dev-lb/c07fc2fba92de3c9"
  to = aws_lb.test
}

resource "aws_lb_listener" "front_end" {
  load_balancer_arn = aws_lb.test.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.test.arn
  }
}

import {
  id = "arn:aws:elasticloadbalancing:ap-south-2:804792415765:listener/app/dev-lb/c07fc2fba92de3c9/53f1eece403f978c"
  to = aws_lb_listener.front_end
}

resource "aws_lb_target_group" "test" {
  name     = "dev-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id
}

import {
  id = "arn:aws:elasticloadbalancing:ap-south-2:804792415765:targetgroup/dev-tg/f626de281afae1ab"
  to = aws_lb_target_group.test
}

resource "aws_lb_target_group_attachment" "example" {
  target_group_arn = aws_lb_target_group.test.arn
  target_id        = aws_instance.example.id
  port             = 8080
}

import {
  to = aws_lb_target_group_attachment.example
  identity = {
    target_group_arn = aws_lb_target_group.test.arn
    target_id        = aws_instance.example.id
    port             = 8080
  }
}

resource "aws_security_group" "import" {
  name        = "apache-sg"
  description = "end users"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }


  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

}

import {
  id = "sg-06f11a01179e7dc47"
  to = aws_security_group.import
}



resource "aws_security_group" "alb" {
  name        = "alb-sg"
  description = "end users"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }


  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

}

import {
  id = "sg-0bfc7be7d3c892ce9"
  to = aws_security_group.alb
}

resource "aws_instance" "example" {
  ami                   = "ami-0116e140616be811c"
  instance_type         = "t3.micro"
  availability_zone     = "ap-south-2b"
  key_name              = "apache"
  subnet_id             = "subnet-07bc196fbb519305d"
  vpc_security_group_ids = [aws_security_group.import.id]

  tags = {
    Name = "apache-app"
    Terraform = "true"
  }
}


import {
  id = "i-05c405e3ae5c2aa91"
  to = aws_instance.example
}





