\# CodSoft DevOps Internship - Task 3



\## Nginx Web Server Deployment



\### Objective

Deploy a static website using Nginx inside a Linux-based Docker container.



\### Technologies Used

\- Nginx

\- Docker

\- Linux Alpine

\- HTML

\- CSS



\### Implementation

1\. Configured Nginx using `default.conf`.

2\. Hosted a static website.

3\. Configured server names `localhost` and `devops.local`.

4\. Added a custom 404 error page.

5\. Added HTTP security response headers.

6\. Exposed Nginx on host port 8080.



\### Verification Results

\- Nginx configuration test: Successful.

\- Website response: HTTP 200 OK.

\- Missing page response: HTTP 404 Not Found.

\- Virtual host test: HTTP 200 OK.

\- Response time: 0.018428 seconds.

\- Downloaded content: 2607 bytes.



\### Build and Run



Build the image:



```bash

docker build -t codsoft-nginx:v1 .

```



Run the container:



```bash

docker run -d -p 8080:80 --name codsoft-nginx codsoft-nginx:v1

```



Open the website:



`http://localhost:8080`



\### Nginx Configuration Test



```bash

docker exec codsoft-nginx nginx -t

```



\### Conclusion

Successfully deployed and tested a static website using Nginx in a Linux-based Docker container.



