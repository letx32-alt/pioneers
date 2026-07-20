# POAF Portal: GitHub Pages Deployment Guide

This repository has been configured with an automatic build and deployment pipeline for **GitHub Pages**. 

Every time you push or upload your code to GitHub, a secure GitHub Action will build your React application and deploy it automatically.

---

## 🚀 One-Time Setup in GitHub Repository Settings

To get your site live on GitHub Pages, follow these three simple steps:

1. **Push your code** to your GitHub repository (on the `main` or `master` branch).
2. Go to your repository page on GitHub and click on the **Settings** tab (the gear icon on the top menu bar).
3. In the left sidebar, click on **Pages** (under the "Code and automation" section).
4. Under **Build and deployment** -> **Source**, ensure **Deploy from a branch** is selected.
5. Under **Branch**, change the dropdown selection from `None` or `main` to **`gh-pages`** and set the folder to **`/ (root)`**, then click **Save**.

Within 1-2 minutes, GitHub Actions will finish deploying, and your site will be live at:
`https://<your-github-username>.github.io/<your-repository-name>/`

---

## 🛠️ Dual-Mode Architecture (How It Works)

Your application has been upgraded with a **dual-mode system** to ensure absolute functionality under static web hosts:

1. **Static Mode (GitHub Pages)**:
   * Since GitHub Pages cannot execute the Express backend server (`server.ts`), the application automatically detects this and activates **Static Mode**.
   * It loads pre-seeded, high-quality data (including Founder Ezra, regional leaders, and general member registries) directly from the embedded JSON data-store.
   * Any new member registrations, chat messages, or clearance configurations are persisted locally in the browser via **localStorage**, making the portal fully interactive!
2. **Full-Stack Mode (Cloud/VPS)**:
   * If you deploy the full-stack server to a service like Railway, Render, or Google Cloud Run, the application will automatically synchronize data in real-time with your **Supabase database** and run the Express APIs (including Gemini AI chat).
