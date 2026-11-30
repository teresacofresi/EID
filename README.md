# Canvas Ledger

A prototype app for **documenting collaborative art made in migrant shelter art classes**. It logs who painted each layer of a shared canvas, lets the painters vote when the piece is finished, and splits each sale fairly between the painters and the art program fund.

Built for EID 101 at The Cooper Union, from the midterm report *Documenting the Process of Collaborative Arts* (Teresa Cofresi, Jiwon Choi, Ben Koljenovic, Hanjun Oh), with stakeholder Mauricio Higuera.

It runs in a web browser on iPhone and laptop. It has no server and no accounts: everything, photos included, is stored on the device in the browser's own storage.

## What it does

| Requirement from the report | How the prototype handles it |
| --- | --- |
| Record each contribution over time | Each canvas has a code and a QR code. A painter starts a session, paints, then photographs the canvas to save a dated layer with their time. |
| Quick, easy documentation | Two taps to start, one photo to finish. On iPhone, **Take photo** opens the camera directly. |
| Permission layering | New painters ask to join a canvas; the painter who started it approves or declines. |
| Democratic decisions | Painters vote that a piece is finished. A majority locks it and lets them list it with an agreed price and fund share. |
| Clear profit split | A table shows the fund's share (50% by default) and each painter's share, by time spent painting. |
| Buyers can find and buy work | The Gallery shows listed pieces, how each was made layer by layer, and where the money goes. Up to 10 editions per piece. *No payment is taken: purchases are only recorded.* |
| Protect identities | Painters use made-up painter names. Every photo is re-saved by the app, which strips location and camera data, and painters confirm no people are in the photo. |
| Low cost, no staff | Free static hosting on GitHub Pages; no server or database to run. |

The app loads two sample canvases the first time it opens. **Me → Erase everything** resets it.

## Put it on GitHub Pages

### Option A: in the browser (no command line)

1. Sign in at [github.com](https://github.com) and click **New repository**. Name it `canvas-ledger`, set it to **Public**, and click **Create repository**.
2. On the new repo page, click **uploading an existing file**.
3. Unzip `canvas-ledger.zip`, open the folder, select **everything inside it** (including the `icons` folder), and drag it onto the page. Click **Commit changes**.
   - `.nojekyll` is a hidden file. If your computer hides it, that's fine; the site works without it.
4. Go to **Settings → Pages**. Under *Build and deployment*, set **Source** to *Deploy from a branch*, choose **main** and **/ (root)**, and click **Save**.
5. After a minute or two, the page shows your link: `https://YOUR-USERNAME.github.io/canvas-ledger/`

### Option B: command line

```bash
cd canvas-ledger
git init
git add .
git commit -m "Canvas Ledger prototype"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/canvas-ledger.git
git push -u origin main
```

Then turn on Pages as in step 4 above.

## Use it on an iPhone

1. Open your GitHub Pages link in **Safari**.
2. Tap **Share → Add to Home Screen**. It opens full screen like an app and works offline after the first visit.

Note: iOS keeps the home-screen app's storage separate from Safari's, so pick one and stick with it.

## Run it on your laptop

- Easiest: open your GitHub Pages link in Chrome, Safari or Edge. The **Use webcam** button works there.
- Without the internet: double-click `index.html`. Everything works except offline caching, and the QR codes show only the canvas code (not a link).
- Local server (to test everything): `python3 -m http.server` in this folder, then go to `http://localhost:8000`.

## QR codes

When the app runs from its own web address, each canvas's QR code holds a link like `…/canvas-ledger/?canvas=CA-7K3Q`. Scanning it with the iPhone camera opens that canvas directly. You can also type the code into the box on the Studio screen.

## Prototype limits

- **Data stays on one device.** Canvases saved on an iPhone don't appear on a laptop or on anyone else's phone. A real version would need a shared, secured database.
- **No real payments.** Buying records a sale so the split and earnings can be shown.
- Clearing the browser's website data deletes everything saved in the app.
- The QR codes and font load from public sites (cdnjs, Google Fonts). If those are blocked, the app still works; it shows the canvas code without a QR image and uses a system font.

## Files

```
index.html             The whole app (HTML, CSS and JavaScript in one file)
manifest.webmanifest   Name, colours and icons for "Add to Home Screen"
sw.js                  Saves the app for offline use
icons/                 App icons
.nojekyll              Tells GitHub Pages to serve the files as-is
```
