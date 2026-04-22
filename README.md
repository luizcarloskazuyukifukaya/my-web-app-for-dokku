# My Web App for Dokku

A simple Node.js web application that displays the current date and time with a timezone selector.

## Features
- Real-time clock display.
- Dropdown menu to switch between different timezones (UTC, Tokyo, New York, etc.).
- Responsive design.

## Local Development & Testing
To run the application locally (outside of Dokku) for quick testing:

1. Navigate to the project directory:
   ```bash
   cd ~/projects/my-web-app-for-dokku
   ```
2. Run the local launch script:
   ```bash
   ./run-local.sh
   ```
3. Access the app via the IP address and port displayed in the terminal (e.g., `http://192.168.0.26:3000`).

## Deployment to Dokku (PaaS)
This project includes an automated script to handle Dokku deployment and port mapping.

### Automated Deployment
To deploy or update the app on your Dokku server:
```bash
cd ~/projects/my-web-app-for-dokku
./deploy-to-dokku.sh
```
This script handles app creation, git remotes, code pushing, and mapping the app to port **8080**.

### Accessing the Deployed App
Once deployed, the app is accessible at:
**`http://<your-server-ip>:8080`**

### Network Architecture
The connection follows this path:
1. **Client (External PC):** Connects to `http://192.168.0.26:8080`.
2. **Host (Server):** Nginx listens on port `8080` and acts as a reverse proxy.
3. **Internal Bridge:** Nginx forwards traffic to the Docker internal network (e.g., `172.17.0.2:5000`).
4. **App (Container):** The Node.js application responds to the request.

This port-based approach allows you to run multiple apps on the same server by assigning each a unique external port (8081, 8082, etc.).

## Secret Management
1. **Do NOT commit secrets to GitHub.** Use the `.env` file (ignored by Git).
2. For local use, copy the template:
   ```bash
   cp .env.template .env
   ```
3. For Dokku, set environment variables via CLI:
   ```bash
   sudo dokku config:set my-web-app MY_SECRET_KEY=your_value
   ```

## GitHub Integration
To push this code to your GitHub repository:
1. Add your remote (if not already done):
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/my-web-app-for-dokku.git
   ```
2. Push your changes:
   ```bash
   git push -u origin main
   ```
