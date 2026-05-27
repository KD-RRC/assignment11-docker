# lastName_firstName_coding_assignment11

A React development environment running inside a Docker container, serving a simple page with an `<h1>Codin 1</h1>` tag on **localhost:7775**.

---

## Prerequisites

Make sure you have the following installed on your machine:

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Windows/Mac) or Docker Engine (Linux)

Verify Docker is running:
```bash
docker --version
```

---

## Project Structure

```
.
├── Dockerfile
└── README.md
```

---

## Setup & Running the App

### Step 1 — Build the Docker Image

Open a terminal in the folder containing the `Dockerfile` and run:

```bash
docker build -t lastName_firstName_coding_assignment11 .
```

> ⚠️ **Note:** The initial build may take a few minutes — it installs Node.js dependencies and scaffolds the React app inside the container.

### Step 2 — Run the Container

```bash
docker run -p 7775:7775 --name lastName_firstName_coding_assignment11 lastName_firstName_coding_assignment11
```

| Flag | Purpose |
|------|---------|
| `-p 7775:7775` | Maps container port 7775 to your local port 7775 |
| `--name` | Names the running container |

### Step 3 — Open the App

Once you see output like:

```
Compiled successfully!

You can now view the app in the browser.

  Local:            http://localhost:7775
```

Open your browser and navigate to:

```
http://localhost:7775
```

or

```
http://127.0.0.1:7775
```

You should see a page displaying:

> # Codin 1

---

## Stopping the Container

To stop the running container:

```bash
docker stop lastName_firstName_coding_assignment11
```

To remove the container after stopping:

```bash
docker rm lastName_firstName_coding_assignment11
```

To remove the image as well:

```bash
docker rmi lastName_firstName_coding_assignment11
```

---

## Troubleshooting

**Port already in use?**
If port 7775 is occupied, stop whatever is using it or choose a different local port:
```bash
docker run -p 7776:7775 --name lastName_firstName_coding_assignment11 lastName_firstName_coding_assignment11
```
Then visit `http://localhost:7776`.

**Container name conflict?**
If you see `container name already in use`, remove the old container first:
```bash
docker rm lastName_firstName_coding_assignment11
```

---

## How It Works

| Component | Detail |
|-----------|--------|
| **Base image** | `node:18-alpine` — lightweight Node.js |
| **WORKDIR** | `/lastName_firstName_site` |
| **Framework** | Create React App (CRA) |
| **Port** | `7775` (set via `ENV PORT=7775`) |
| **Display** | `<h1>Codin 1</h1>` rendered in `App.js` |