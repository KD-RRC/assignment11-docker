# Assignment 11 - Docker File
**Container Name:** khalil_depeazer_coding_assignment11

This is my Docker setup for Assignment 11. The goal was to create a development environment using Docker that runs a React app displaying an `<h1>` tag with the text "Codin 1" on localhost:7775.

---

## What You Need Before Starting

Make sure you have Docker Desktop installed on your computer. You can download it at docker.com/products/docker-desktop.

If you're on Windows, you'll also need WSL 2 enabled. To do that, open PowerShell as an administrator and run:

```
wsl --install
```

Restart your computer after that before moving on.

---

## How to Get It Running

**Step 1 - Clone or download the project files**

Make sure you have these files in the same folder:
- Dockerfile
- App.js
- index.js
- README.md

**Step 2 - Open a terminal in that folder**

On Windows you can open PowerShell, navigate to the folder using:

```
cd "path\to\your\folder"
```

**Step 3 - Build the Docker image**

```
docker build -t khalil_depeazer_coding_assignment11 .
```

This will take a few minutes the first time since it needs to download Node.js and set up the React app inside the container.

**Step 4 - Run the container**

```
docker run -p 7775:7775 --name khalil_depeazer_coding_assignment11 khalil_depeazer_coding_assignment11
```

**Step 5 - Open the app**

Once you see "Compiled successfully!" in the terminal, open your browser and go to:

```
http://localhost:7775
```

You should see a page that says **Codin 1**.

---

## Stopping the App

When you're done, press `Ctrl + C` in the terminal to stop it. Then to clean up the container run:

```
docker stop khalil_depeazer_coding_assignment11
docker rm khalil_depeazer_coding_assignment11
```

---

## Project Structure

```
project folder/
├── Dockerfile       <- sets up the container environment
├── App.js           <- the React component that displays "Codin 1"
├── index.js         <- entry point for the React app
└── README.md        <- this file
```

---

## How the Dockerfile Works

The Dockerfile starts with a Node.js base image and sets the working directory to `/depeazer_khalil_site`. It then creates a new React app using Create React App, copies in my custom `App.js` and `index.js` files to replace the defaults, and sets the port to 7775 before starting the development server. The `App.js` just returns a simple `<h1>Codin 1</h1>` and the `index.js` uses the React 18 `createRoot` method to render it.


** Sidenote: My CPU was unable to run the Docker Desktop app due to virtualization issues with my CPU, but I was able to complete this assignment using wsl instead. Everything else was done correctly following the steps. I just had to do  extra steps in order to get everything working