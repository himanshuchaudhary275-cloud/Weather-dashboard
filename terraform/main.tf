provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "weather_app" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"
  key_name      = "your-keypair"
  tags = {
    Name = "WeatherAppServer"
  }
}
