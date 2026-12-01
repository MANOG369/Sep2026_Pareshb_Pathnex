# Day 28 - Docker Save, Load and Backup

## 1. Save Docker Image
```bash
docker save -o pathnex-nginx.tar pathnex-nginx
```

## 2. Load Docker Image
```bash
docker load -i pathnex-nginx.tar
```

## 3. Backup Docker Volume
Instructor command (output path needs correction):
```bash
docker run --rm -v pathnex-volume:/data -v $(pwd):/backup ubuntu tar czf /backup pathnex-backup.tar.gz /data
```

Corrected command:
```bash
docker run --rm -v pathnex-volume:/data -v "$(pwd):/backup" ubuntu tar czf /backup/pathnex-backup.tar.gz /data
```

## Explanation
- docker save exports an image to a TAR archive.
- docker load imports an image from a TAR archive.
- The volume backup command creates a compressed TAR.GZ archive.
- The Docker image pathnex-nginx and volume pathnex-volume must exist before running these commands.
- The ubuntu image must also be available or pulled.

## Validation status
- Docker is not installed on the EC2 machine.
- Commands documented only; execution not performed.
- No Docker resources were created.
