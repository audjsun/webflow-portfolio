# Audrey Sun — Portfolio

Seattle-based UX/UI designer passionate about accessible and inclusive design.
A plain HTML/CSS site (no build step) hosted on GitHub Pages.

```
index.html          home — hero + project cards
about.html          about — bio + photo galleries
css/style.css       all styles
js/main.js          sun cursor glow (mouse only, respects reduced motion)
assets/             images, fonts, resume
fetch-assets.sh     one-time: copies assets from the old Webflow site
```

## First-time setup

1. **Pull the assets** (images, Metropolis font, resume) from Webflow into `assets/`:
   ```bash
   bash fetch-assets.sh
   ```
2. **Create the repo** on GitHub. Name it `<your-username>.github.io` to get the
   site at `https://<your-username>.github.io`, or any name to get
   `https://<your-username>.github.io/<repo-name>/`.
3. **Push:**
   ```bash
   git init
   git add .
   git commit -m "Portfolio"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<repo-name>.git
   git push -u origin main
   ```
4. **Turn on Pages:** repo → Settings → Pages → Source: *Deploy from a branch* →
   Branch: `main`, folder `/ (root)` → Save. The site goes live in a minute or two.

Prefer no terminal? Use GitHub's web UI: create the repo, click
*Add file → Upload files*, and drag in everything in this folder.

## Updating

- **Add a project:** copy one `<li>` in `index.html`'s `.project-grid`, swap the
  Notion link, image (800×800 works well) and alt text.
- **New resume:** replace `assets/Audrey_Sun_Resume.pdf` (keep the name).
- **Preview locally:** `python3 -m http.server` then open http://localhost:8000.

## Custom domain (optional)

Settings → Pages → Custom domain, then add the DNS records GitHub shows you.
