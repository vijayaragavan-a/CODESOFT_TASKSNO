# CodSoft DevOps Internship Project

**Project:** DevOps Lab - a static website delivered through Nginx in a Docker container.

This single project is designed to provide evidence for three CodSoft assignment areas:

1. **Task 1 - Dockerized Web Application:** `Dockerfile` packages the website and Nginx. Build and run it locally.
2. **Task 2 - Git & GitHub Workflow:** manage this project in a Git repository, create branches and commits, and use a pull request.
3. **Task 3 - Nginx Web Server Deployment:** `nginx/default.conf` defines the Nginx server block (`localhost` and `devops.local`) and a custom 404 page.

> Note: This project runs Nginx inside the official Linux-based `nginx:alpine` container. If your internship evaluator specifically requires installing Nginx directly in a Linux distribution (rather than in a Linux container), use the optional WSL Ubuntu route in `START_HERE.md` as well.

## Run with Docker

Open PowerShell in this project folder:

```powershell
docker build -t codsoft-devops:1.0 .
docker run -d --name codsoft-devops -p 8080:80 codsoft-devops:1.0
```

Open <http://localhost:8080>.

Test the custom 404 page by opening <http://localhost:8080/not-found>.

Useful commands:

```powershell
docker ps
docker logs codsoft-devops
docker exec codsoft-devops nginx -t
docker stop codsoft-devops
docker rm codsoft-devops
```

If the container name is already in use, stop and remove the old container before running it again.

## Repository structure

```text
CODSOFT_TASKSNO/
├── Dockerfile
├── README.md
├── START_HERE.md
├── nginx/
│   └── default.conf
└── website/
    ├── index.html
    ├── styles.css
    └── 404.html
```

## Evidence to capture

- GitHub repository page showing the files and commit history.
- GitHub branch and pull request showing the workflow.
- Docker build completed successfully in the terminal.
- `docker ps` showing the running container.
- Website open at `http://localhost:8080`.
- Custom 404 page open at `http://localhost:8080/not-found`.
- Successful Nginx syntax test from `docker exec codsoft-devops nginx -t`.

## Scope and limitations

This is a static demo website. It does not contain a backend, database, public cloud deployment, or HTTPS certificate. HTTPS and cloud deployment are bonus items in the CodSoft slides, not required for the basic version of these tasks.
