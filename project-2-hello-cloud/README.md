# Project 2 — Hello Cloud: A First Cloud Deployment

**Book Reference:** Module 9 — Mini Project #2: Deploy to the Cloud

---

## What This Project Is

Hello Cloud is a minimal Python web application deployed to an AWS EC2 instance.

The project is not about the application itself — it is about understanding the complete flow from local development to a running service on a remote machine.

```
Local code → GitHub → EC2 instance → Running application → Browser
```

---

## Project Structure

```
project-2-hello-cloud/
├── app.py              # Flask web application
├── requirements.txt    # Python dependencies
├── Dockerfile          # Container definition (reference from Module 8)
└── README.md           # This file
```

---

## Skills Practised

| Skill | Where Used |
|---|---|
| Python (Flask) | `app.py` — web application |
| Git & GitHub | Moving code from local to remote |
| Linux (SSH) | Connecting to the EC2 instance |
| Linux (package management) | Installing Python, Git on EC2 |
| Cloud (AWS EC2) | Hosting the application |
| Networking (ports, security groups) | Making the app accessible on port 5000 |
| Docker (optional) | Container reference from Module 8 |

---

## Deployment Steps

### Prerequisites

- AWS account (free tier)
- GitHub account
- A terminal (Mac/Linux) or Git Bash (Windows)

---

### Step 1 — Run the Application Locally

```bash
pip install flask
python3 app.py
```

Open your browser at `http://localhost:5000` — you should see:

```
Your application is running.
```

---

### Step 2 — Push to GitHub

```bash
git init
git add .
git commit -m "Initial cloud app"
git remote add origin https://github.com/<your-username>/hello-cloud.git
git push -u origin main
```

---

### Step 3 — Launch an EC2 Instance (AWS Console)

1. Log in to the AWS Console
2. Navigate to **EC2 → Launch Instance**
3. Choose:
   - OS: **Amazon Linux 2** or **Ubuntu**
   - Instance type: **t2.micro** (free tier)
   - Key pair: create and download a `.pem` file
   - Security group: allow inbound **TCP port 5000** from anywhere (`0.0.0.0/0`)
4. Launch the instance
5. Note the **Public IPv4 address**

---

### Step 4 — Connect to the EC2 Instance via SSH

```bash
chmod 400 your-key.pem
ssh -i "your-key.pem" ec2-user@<public-ip>
```

For Ubuntu instances, use `ubuntu` instead of `ec2-user`:

```bash
ssh -i "your-key.pem" ubuntu@<public-ip>
```

When you see a prompt like `ec2-user@ip-...`, you are on the server.

---

### Step 5 — Install Python and Git on the Server

**Amazon Linux:**
```bash
sudo yum update -y
sudo yum install python3 git -y
```

**Ubuntu:**
```bash
sudo apt-get update -y
sudo apt install python3 git -y
```

---

### Step 6 — Clone the Repository and Install Dependencies

```bash
git clone https://github.com/<your-username>/hello-cloud.git
cd hello-cloud
pip3 install -r requirements.txt
```

---

### Step 7 — Run the Application

```bash
python3 app.py
```

You should see:

```
Running on http://0.0.0.0:5000
```

---

### Step 8 — Access from Your Browser

On your local machine, open:

```
http://<your-ec2-public-ip>:5000
```

If the page loads with `Your application is running.` — the deployment is complete.

---

## Available Routes

| Route | Response |
|---|---|
| `/` | `Your application is running.` |
| `/health` | `OK` (status 200) |
| `/about` | Short project description |

---

## Optional — Run with Docker (Module 8 Reference)

If Docker is installed on the server or locally:

```bash
docker build -t hello-cloud .
docker run -p 5000:5000 hello-cloud
```

---

## Troubleshooting

| Issue | Fix |
|---|---|
| SSH refuses key | Run `chmod 400 your-key.pem` before connecting |
| Browser cannot reach the app | Check EC2 security group allows port 5000 inbound |
| `flask` not found | Run `pip3 install flask` or `pip3 install -r requirements.txt` |
| Port already in use | Kill the existing process or choose a different port |

---

## Reflection Questions

After completing this project, ask yourself:

- Can I explain what each step in the deployment flow does?
- Why does `host="0.0.0.0"` matter when running on EC2?
- What does `requirements.txt` do and why is it needed?
- What would break if the security group did not allow port 5000?
