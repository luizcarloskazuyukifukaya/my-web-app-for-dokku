# My Web App for Dokku

A simple Node.js web application that displays the current date and time with a timezone selector.

## Features
- Real-time clock display.
- Dropdown menu to switch between different timezones (UTC, Tokyo, New York, etc.).
- Responsive design.

## Local Testing
To run the application locally and make it accessible to other devices on your network:

1. Navigate to the project directory:
   ```bash
   cd ~/projects/my-web-app-for-dokku
   ```
2. Run the local launch script:
   ```bash
   ./run-local.sh
   ```
3. Access the app via the IP address and port displayed in the terminal (e.g., `http://<your-server-ip>:3000`).

## Deployment to Dokku
This application is configured for deployment on a Dokku PaaS.

1. Create the app on your Dokku server:
   ```bash
   dokku apps:create my-web-app
   ```
2. Add the Dokku remote to your local git repository:
   ```bash
   git remote add dokku dokku@sr3aiserver:my-web-app
   ```
3. Push the code to deploy:
   ```bash
   git push dokku main
   ```

## Secret Management
If this application requires sensitive information (API keys, database credentials, etc.):

1. **Do NOT commit secrets to GitHub.** Use a `.env` file for local development (which is ignored by git).
2. For Dokku, set environment variables using the CLI:
   ```bash
   dokku config:set my-web-app MY_SECRET_KEY=your_value
   ```
3. In the code, access these via `process.env.MY_SECRET_KEY`.

## GitHub Setup
To push this code to your own GitHub repository:
1. Create a new repository on GitHub.
2. Add the remote:
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/my-web-app-for-dokku.git
   ```
3. Push the code:
   ```bash
   git push -u origin main
   ```

## Handling Secrets Locally
1. Copy the template to a real .env file:
   ```bash
   cp .env.template .env
   ```
2. Edit `.env` and add your secrets. This file is ignored by Git and will not be pushed to GitHub.
