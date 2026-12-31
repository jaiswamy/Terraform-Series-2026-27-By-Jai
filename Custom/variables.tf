variable "sn_az" {
    type = string
    default = ""
}

variable "sn_cidr" {
    type = string
    default = ""
}

variable "sn_pvt_cidr" {
    type = string
    default = ""
}

variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/24"
}

variable "pub_key" {
    type = string
    default = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAsSxl4x13CMPDMaJl0cMObElIVVqLMlC5lsnmPNubci VYTURRINSTALL@VTR2024002"
}

variable "ami" {
    type = string
    default = "ami-0b987af074c2b722b"
}

variable "instance_type" {
    type = string
    default = "t3.small"
}

variable "pub_ip" {
    type = bool
    default = "true"
}

variable "pvt_ip" {
    type = bool
    default = "false"
}