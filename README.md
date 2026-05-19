# pyrot-site

Static website for **Pyrot** (a local-first speech-to-text desktop app), ready for standard **GitHub Pages** with no build step.
Includes built-in language switching for **English**, **Ukrainian**, and **Hungarian**.

## Run locally (Docker, recommended)

1. Open a terminal in `pyrot-site`.
2. Ensure Docker is running (supports both `docker compose` and `docker-compose`).
3. Start:

```powershell
.\start.cmd
```

4. Open `http://localhost:8080` in your browser.
5. Stop:

```powershell
.\stop.cmd
```

## Run locally (without Docker)

1. Open a terminal in `pyrot-site`.
2. Start a local server with one of these commands:

```powershell
# If Python 3 is available
python3 -m http.server 8080

# If only Python 2.x is available
python -m SimpleHTTPServer 8080
```

3. Open `http://localhost:8080` in your browser.

## Deploy to GitHub Pages (default)

1. Push the `main` branch containing the `pyrot-site` files to your site repository.
2. In GitHub, open `Settings` -> `Pages`.
3. Set `Source` to **Deploy from a branch**.
4. Set `Branch` to `main` and folder to `/ (root)`.
5. Save and wait for publishing.

After that, the site will be available on the default GitHub Pages URL for your repository.
