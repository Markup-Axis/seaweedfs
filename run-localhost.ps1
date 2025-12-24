# SeaweedFS Localhost Startup Commands
# Run these commands after Docker Desktop is started

# 1. Navigate to the project directory
cd "c:\Users\Eganow Samson\Desktop\Labels\seaweedfs"

# 2. Pull the latest images (optional but recommended)
docker-compose pull

# 3. Start all SeaweedFS services
docker-compose up -d

# 4. Check service status
docker-compose ps

# 5. View logs (optional)
docker-compose logs -f

# 6. Access the services at:
# - Master UI: http://localhost:9333
# - Filer UI: http://localhost:8888
# - S3 API: http://localhost:8333
# - WebDAV: http://localhost:7333

# To stop the services:
# docker-compose down

# To stop and remove volumes (WARNING: deletes all data):
# docker-compose down -v
