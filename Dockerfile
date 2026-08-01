# Base image (OS)
FROM python:3.11 AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt

FROM python:3.11-slim

# Working directory

WORKDIR /app

# Copy src code to container

COPY --from=builder /usr/lib/python3.11/site-packages/ /usr/lib/python3.11/site-packages/

# Run the build commands

COPY . .
# expose port 80

EXPOSE 80

# serve the app / run the app (keep it running)

CMD ["python","app.py"]

