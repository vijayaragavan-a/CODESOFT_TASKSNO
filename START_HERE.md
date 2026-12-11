# Start Here - Finish the CodSoft DevOps Tasks

## A. Check your tools

Open PowerShell and run:

```powershell
git --version
docker --version
docker info
```

- If `git --version` prints a version, Git is installed. Otherwise install Git for Windows from https://git-scm.com/download/win.
- If Docker commands are not found, install Docker Desktop using the official Windows instructions: https://docs.docker.com/desktop/setup/install/windows-install/ . Start Docker Desktop after installation. Docker Desktop normally uses its WSL 2 backend on Windows.
- If `docker info` cannot connect to the daemon, make sure Docker Desktop has finished starting, then retry.

## B. Complete Task 1 - Dockerized Web Application

From this folder in PowerShell:

```powershell
docker build -t codsoft-devops:1.0 .
docker run -d --name codsoft-devops -p 8080:80 codsoft-devops:1.0
```

Open `http://localhost:8080` and `http://localhost:8080/not-found` in your browser.

Validate Nginx:

```powershell
docker exec codsoft-devops nginx -t
docker ps
```

If port 8080 is occupied, use `-p 8081:80` and open `http://localhost:8081` instead.

## C. Complete Task 3 - Nginx Web Server Deployment

The Docker image uses the Linux-based `nginx:alpine` image, so Nginx is configured and served inside a Linux container. The `nginx/default.conf` file contains the server block and custom 404 error page.

To additionally demonstrate a direct Linux installation, use WSL Ubuntu if available and permitted on your Windows device:

1. Open PowerShell as Administrator and run `wsl --install -d Ubuntu`.
2. Restart Windows if prompted, then open Ubuntu from the Start menu and complete its first-run setup.
3. In Ubuntu, run:

```bash
sudo apt update
sudo apt install nginx -y
sudo systemctl status nginx
```

4. Copy the project website into Nginx's default web root from Ubuntu. Replace `<WINDOWS-USERNAME>` with your Windows profile folder name:

```bash
sudo cp /mnt/c/Users/<WINDOWS-USERNAME>/Downloads/CODSOFT_TASKSNO/website/index.html /var/www/html/index.html
sudo cp /mnt/c/Users/<WINDOWS-USERNAME>/Downloads/CODSOFT_TASKSNO/website/styles.css /var/www/html/styles.css
sudo cp /mnt/c/Users/<WINDOWS-USERNAME>/Downloads/CODSOFT_TASKSNO/website/404.html /var/www/html/404.html
```

5. To configure a custom 404 response for the default site, edit `/etc/nginx/sites-available/default` and add this line inside its `server { ... }` block:

```nginx
error_page 404 /404.html;
```

6. Test and reload Nginx:

```bash
sudo nginx -t
sudo systemctl reload nginx
```

7. In Windows, open `http://localhost` and `http://localhost/not-found`.

WSL/systemd availability can vary by installation. If `systemctl` is unavailable, use `sudo service nginx start` and `sudo service nginx reload` instead.

## D. Complete Task 2 - Git & GitHub Workflow

### 1. Create the GitHub repository

On GitHub, create a **public** repository named exactly `CODSOFT_TASKSNO`. Do not initialize it with a README because this project already contains one.

### 2. Initialize and push this local project

Run these commands in PowerShell from the project folder. Replace the URL with the HTTPS URL of your new GitHub repository.

```powershell
git init
git add .
git commit -m "Initial CodSoft DevOps project"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/CODSOFT_TASKSNO.git
git push -u origin main
```

If Git asks who you are, configure your name and email (use the email associated with your GitHub account):

```powershell
git config --global user.name "Your Name"
git config --global user.email "YOUR-EMAIL"
```

Then repeat the commit command if the first commit did not succeed.

### 3. Show branch and pull-request workflow

```powershell
git switch -c feature/project-readme
git status
git add README.md
git commit -m "Document project setup and evidence"
git push -u origin feature/project-readme
```

On GitHub, open a pull request from `feature/project-readme` into `main`, review it, then merge it.

### 4. Demonstrate a merge conflict safely

Do this only after the pull request above is merged. Create a feature branch first, then make a different edit to the same README sentence on each branch.

```powershell
git switch main
git pull
git switch -c feature/conflict-practice
```

On `feature/conflict-practice`, edit one existing sentence in `README.md`, then save and commit it:

```powershell
git add README.md
git commit -m "Update project description on feature branch"
```

Now change to `main` and edit that **same sentence** differently. Commit the main-branch change:

```powershell
git switch main
```

Edit the same sentence in `README.md` with different wording, then run:

```powershell
git add README.md
git commit -m "Update project description on main"
```

Merge the updated `main` into the feature branch:

```powershell
git switch feature/conflict-practice
git merge main
```

Git should report a conflict because both branches changed the same line. Open `README.md`, keep one correct final version and remove the conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`). Then finish:

```powershell
git add README.md
git commit -m "Resolve README merge conflict"
git push -u origin feature/conflict-practice
```

Open and merge a second pull request on GitHub. For a small learning repo, do not enable branch protection until after the pull-request demonstrations, because it can block direct pushes to `main`.

Open and merge a second pull request on GitHub. For a small learning repo, do not enable branch protection until after the pull-request demonstrations, because it can block direct pushes to `main`.

## E. Video demo outline (about 60-90 seconds)

1. Introduce the CodSoft DevOps project and its objective.
2. Show the GitHub repository and the commit / pull request history.
3. Show the Dockerfile and Nginx configuration.
4. Show the successful Docker build and running container.
5. Open the deployed website and the custom 404 page in the browser.
6. Explain that Nginx is running in a Linux-based Docker container; show WSL Ubuntu deployment too if you completed that optional direct-Linux step.

Post the demo video on LinkedIn with the repository link and `#codsoft`, as requested in the internship slides.
