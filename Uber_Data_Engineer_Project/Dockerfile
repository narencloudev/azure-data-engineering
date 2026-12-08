FROM ghcr.io/astral-sh/uv:python3.11-bookworm-slim
WORKDIR /app

# Install exact dependencies from the repo's uv.lock
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev

# Copy all project files (api.py, connection.py, data.py, templates/, etc.)
COPY . .

# Expose FastAPI port and start the server
EXPOSE 8000
CMD ["uv", "run", "api.py"]
