# SecureDevOps

## Run Tests

Run the following command from the root of the repository.

```shell
dotnet test src
```

## Building the Docker Image

Run the following commands to build the images from the root of the repository.

```shell
imageName="sdo/api"

docker build --platform linux/amd64 -t "${imageName}:1.0.0" -f src/SecureDevOps.Api/Dockerfile src
docker tag "${imageName}:1.0.0" "${imageName}:latest"

# Production
docker run -d --rm --name sdo-api-latest -p 8080:8080 sdo/api:latest

# Development
docker run -d --rm --name sdo-api-latest -p 8080:8080 -e ASPNETCORE_ENVIRONMENT=Development sdo/api:latest
```
