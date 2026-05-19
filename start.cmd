@echo off
setlocal

where docker >nul 2>nul
if errorlevel 1 (
  echo Docker is not installed or not available in PATH.
  exit /b 1
)

set "COMPOSE_CMD="
docker compose version >nul 2>nul && set "COMPOSE_CMD=docker compose"
if not defined COMPOSE_CMD (
  docker-compose version >nul 2>nul && set "COMPOSE_CMD=docker-compose"
)

if not defined COMPOSE_CMD (
  echo Docker Compose is required ^(docker compose or docker-compose^).
  exit /b 1
)

%COMPOSE_CMD% -f docker-compose.yml up -d --build
if errorlevel 1 exit /b %errorlevel%

echo.
echo Pyrot site is running at http://localhost:8080
