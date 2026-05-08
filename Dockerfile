# Main repo image. It composes both submodule images by sequentially
# running each app inside a single Python container. You can also build
# and run each submodule's Dockerfile independently.

FROM python:3.12-slim

WORKDIR /app

COPY hello-world/app.py    /app/hello-world/app.py
COPY hello-universe/app.py /app/hello-universe/app.py

CMD ["sh", "-c", "python hello-world/app.py && python hello-universe/app.py"]
