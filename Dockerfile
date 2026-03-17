# -------- Base Image (Node 22 + Debian Bookworm) --------
FROM node:22-bookworm

# -------- Install Python + system deps --------
RUN apt-get update && apt-get install -y \
    python3 \
    python3-venv \
    python3-pip \
    python3-dev \
    build-essential \
    libffi-dev \
    libcairo2 \
    libpango-1.0-0 \
    libpangocairo-1.0-0 \
    libgdk-pixbuf-2.0-0 \
    libxml2 \
    libxslt1.1 \
    shared-mime-info \
    wkhtmltopdf \
    && apt-get clean

# -------- Ensure python3 command --------
RUN ln -sf /usr/bin/python3 /usr/bin/python

# -------- Set working directory --------
WORKDIR /app

# -------- Copy package files --------
COPY package*.json ./

# -------- Install Node dependencies --------
RUN npm install

# -------- Copy project --------
COPY . .

# -------- Install Python dependencies --------
RUN pip3 install --no-cache-dir -r requirements.txt

# -------- Expose port --------
EXPOSE 8080

# -------- Start app --------
CMD ["node", "server.js"]