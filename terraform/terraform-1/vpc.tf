resource "aws_vpc" "myvpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "myvpc-${var.project_name}"
  }
}

resource "aws_subnet" "pvt-subnet" {
   vpc_id = aws_vpc.myvpc.id
   cidr_block = "10.0.1.0/24"
   tags = {
     Name = "pvt-subnet-${var.project_name}"
   }
}

resource "aws_subnet" "pub-subnet" {
   vpc_id = aws_vpc.myvpc.id
   cidr_block = "10.0.2.0/24"
   tags = {
     Name = "pub-subnet-${var.project_name}"
   }

   map_public_ip_on_launch = true
}


resource "aws_route_table" "myroute" {
    vpc_id = aws_vpc.myvpc.id
    route {
        cidr_block = "10.0.0.0/24"
        gateway_id = aws_internet_gateway.myig.id
        }
}

resource "aws_internet_gateway" "myig" {
    vpc_id = aws_vpc.myvpc.id

    tags = {
      Name = "igw-${var.project_name}"
    }
}

resource "aws_route_table_association" "myrta" {
    subnet_id = aws_subnet.pub-subnet.id
    route_table_id = aws_route_table.myroute.id
}