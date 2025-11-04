
# Weather Dashboard DevOps Project

This project demonstrates a full DevOps pipeline for a Weather Dashboard web app.

---

## 🌦️ Run Locally (For Testing)

### 1. Clone or Extract Project
```bash
git clone <your-repo-url>
cd weather-dashboard
```

### 2. Set Up Python App
```bash
cd app
pip install -r requirements.txt
export OPENWEATHER_API_KEY=your_api_key_here   # or set in .env on Windows
python app.py
```
Visit: [http://localhost:5000](http://localhost:5000)

---

## 🐳 Run with Docker
```bash
cd docker
docker build -t weather-app .
docker run -p 5000:5000 -e OPENWEATHER_API_KEY=your_api_key_here weather-app
```
Visit: [http://localhost:5000](http://localhost:5000)

---

## ☁️ Deploy to AWS with Terraform & Ansible
1. Configure your AWS CLI (`aws configure`)
2. Provision EC2 instance:
```bash
cd terraform
terraform init
terraform apply
```
3. Deploy app on EC2 using Ansible:
```bash
ansible-playbook -i <EC2_PUBLIC_IP>, ansible/deploy.yml
```

---

## 🔄 Jenkins CI/CD
1. Add project repo to Jenkins.
2. Configure credentials for DockerHub and AWS.
3. Use the provided `Jenkinsfile` to automate build & deployment.

---

## 📊 Monitoring
- Run Prometheus:
```bash
docker run -d -p 9090:9090 prom/prometheus
```
- Run Grafana:
```bash
docker run -d -p 3000:3000 grafana/grafana
```

---

## 📁 Project Structure
```
weather-dashboard/
├── app/            # Flask web app
├── docker/         # Dockerfile
├── terraform/      # AWS Infra scripts
├── ansible/        # Ansible deployment
├── jenkins/        # Jenkins pipeline
└── README.md
```

Replace all placeholders like `your_api_key_here` and `<EC2_PUBLIC_IP>` with real values.

Enjoy building and testing locally before cloud deployment!
