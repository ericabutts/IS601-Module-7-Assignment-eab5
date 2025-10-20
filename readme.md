# MODULE 7

![GitHub Repo](/qr_codes/QRCode_20251020050906.png "MY QR CODE LINK")

![Docker QR Image](/qr_codes/QRCode_20251020050906.png "MY QR CODE LINK")

Run the Docker image:
docker build -t qr-code-generator-app .
docker run -d --name qr-generator qr-code-generator-app
docker tag qr-code-generator-app <your-dockerhub-username>/qr-code-generator-app
docker push <your-dockerhub-username>/qr-code-generator-app
