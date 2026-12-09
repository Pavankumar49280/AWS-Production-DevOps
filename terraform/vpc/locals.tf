locals {

  az_count = length(data.aws_availability_zones.available.names)
  azs      = slice(data.aws_availability_zones.available.names, 0, 3)

}