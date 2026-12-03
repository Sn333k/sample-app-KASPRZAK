#!/bin/bash
set -e
rm -rf tempdir
docker rm -f samplerunning 2>/dev/null || true
mkdir -p tempdir/templates tempdir/static
cp sample_app.py tempdir/
cp -r templates/. tempdir/templates/
cp -r static/. tempdir/static/
cat > tempdir/Dockerfile <<'EOF'
FROM python:3.11-slim
LABEL student="Franciszek Kasprzak"
RUN pip install --no-cache-dir --progress-bar off flask
COPY ./static /home/myapp/static/
COPY ./templates /home/myapp/templates/
COPY sample_app.py /home/myapp/
EXPOSE 5050
CMD ["python3", "/home/myapp/sample_app.py"]
EOF
cd tempdir
DOCKER_BUILDKIT=0 docker build -t sampleapp .
docker run -d -p 5050:5050 --name samplerunning sampleapp
docker ps -a
