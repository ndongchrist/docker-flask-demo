# Step 1 — choose a base image
FROM python:3.14-slim

# Step 2 — set working directory inside the container
WORKDIR /flask-app

# Step 3 — copy and install dependencies first (layer cache trick)
COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Step 4 — copy the rest of the code
COPY app/ .

# Step 5 — tell Docker what port the app uses
EXPOSE 5000

# Step 6 — the command that runs when the container starts
CMD ["python", "app.py"]