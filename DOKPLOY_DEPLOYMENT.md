# SeaweedFS Dokploy Deployment

This guide will help you deploy SeaweedFS to Dokploy using Docker Compose.

## Prerequisites

- Dokploy instance running
- Docker and Docker Compose support in Dokploy
- Sufficient disk space for data storage

## Components

This deployment includes:

1. **SeaweedFS Master** - Coordinates the cluster (Port: 9333)
2. **SeaweedFS Volume** - Stores the actual file data (Port: 8080)
3. **SeaweedFS Filer** - Provides POSIX-like filesystem interface (Port: 8888)
4. **SeaweedFS S3 Gateway** - S3-compatible API (Port: 8333)
5. **SeaweedFS WebDAV** - WebDAV protocol support (Port: 7333)

## Deployment Steps

### 1. Deploy to Dokploy

1. In your Dokploy dashboard, create a new application
2. Choose "Docker Compose" as the deployment method
3. Upload or paste the contents of the `docker-compose.yml` file
4. Configure environment variables if needed (see below)
5. Deploy the application

### 2. Port Configuration

The following ports will be exposed:

- `9333` - Master HTTP API
- `19333` - Master gRPC
- `8080` - Volume Server HTTP
- `18080` - Volume Server gRPC
- `8888` - Filer HTTP API
- `18888` - Filer gRPC
- `8333` - S3 API Gateway
- `7333` - WebDAV Gateway
- `9324-9327` - Metrics ports

### 3. Volume Mounts

The deployment uses named volumes for persistence:

- `master-data` - Master server data
- `volume-data` - Volume server data (your actual files)
- `filer-data` - Filer metadata

### 4. Health Checks

All services include health checks to ensure proper startup order and monitoring.

## Configuration

### S3 Gateway Configuration

The S3 gateway is configured with default credentials:
- Access Key: `some_access_key1`
- Secret Key: `some_secret_key1`

You can modify the S3 configuration by editing `docker/compose/s3.json`.

### Environment Variables

You can customize the deployment using environment variables:

```yaml
environment:
  - WEED_S3_DEFAULT_FOLDER_BEHAVIOR=FolderOnList
  - WEED_FILER_OPTIONS="-defaultReplicaPlacement=001"
```

## Access URLs

After deployment, you can access SeaweedFS through:

- **Master UI**: `http://your-dokploy-domain:9333`
- **Filer UI**: `http://your-dokploy-domain:8888`
- **S3 API**: `http://your-dokploy-domain:8333`
- **WebDAV**: `http://your-dokploy-domain:7333`

## Scaling

To scale the deployment:

1. Add more volume servers by modifying the compose file
2. Increase replication settings
3. Add more master servers for high availability

## Monitoring

Metrics are available on ports 9324-9327 for Prometheus scraping.

## Security Considerations

1. Change default S3 credentials in production
2. Use proper network security and firewall rules
3. Enable TLS/SSL for production deployments
4. Consider using secrets management for sensitive data

## Troubleshooting

### Common Issues

1. **Services not starting**: Check logs in Dokploy dashboard
2. **Permission errors**: Ensure volume mounts have correct permissions
3. **Network connectivity**: Verify internal Docker network is working
4. **Port conflicts**: Ensure no other services are using the same ports

### Useful Commands

```bash
# Check cluster status
curl http://localhost:9333/cluster/status

# List volumes
curl http://localhost:9333/dir/status

# Check filer health
curl http://localhost:8888/

# S3 API test
curl http://localhost:8333/
```

## Additional Resources

- [SeaweedFS Documentation](https://github.com/seaweedfs/seaweedfs/wiki)
- [SeaweedFS Docker Hub](https://hub.docker.com/r/chrislusf/seaweedfs/)
- [Dokploy Documentation](https://dokploy.com/docs)
