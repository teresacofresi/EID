# Collaborative Arts Documentation

A working prototype app for **documenting collaborative art**. Painters find an artwork, ask to join, log painting sessions with a photo at the end of each one, and browse the artwork's version history. When the piece is done, the team votes to sell it, lists it in a marketplace, and the proceeds are split by each person's contribution.

Built for EID 101 at The Cooper Union, from the midterm report *Documenting the Process of Collaborative Arts* (Teresa Cofresi, Jiwon Choi, Ben Koljenovic, Hanjun Oh), with stakeholder Mauricio Higuera. The design follows the team's [Lovable prototype](https://collaborative-arts.lovable.app/).

It runs in a web browser on iPhone and laptop: a phone layout with bottom tabs on small screens, and a desktop layout with a sidebar, a wide map and two-column screens on large ones. It has no server and no accounts. Everything, photos included, is stored on the device in the browser's own storage.

## Screens

On phones, the bottom bar is **Map · My works · (scan) · Market · Account**. On laptops, the same items are in a sidebar on the left. Buyers only get **Market · (scan) · Account**.

| Screen | What works |
| --- | --- |
| **My works** | Your artworks, a search bar, a preview of your team chats, and **+ Start a new artwork**. The bell shows join requests, approvals and votes. |
| **Map** | A real map of New York City. Each pin is a **location** with a letter and a badge showing how many artworks are there. Tap a pin to open a side panel listing them. On laptops, the list beside the map is grouped by location. |
| **New artwork** | Fills in your location from the phone (with permission), or joins a nearby existing location. Suggests tags from the title and details. |
| **Details** | Latest photo, collaborators, description, tags, Google Maps link, **Show on map** and **Request to Join**. Team members get **Start a session** and, below it, **Request to sell** (no session needed). Only the artwork's creator sees **Edit title & details** and **Move pin**. |
| **Start / End a Session** | Live timer, notes that post to the team chat, then a camera viewfinder to photograph the artwork. |
| **History** | Every version, newest to original, with who painted it, how long and their notes. **Play** runs them as a time-lapse. |
| **Team Chat** | Messages, plus **Request to sell**. Everyone must approve the sale, and the team votes on how to split the money: **by time painted**, **equal shares**, or **custom percentages** (discussed in the chat). Anyone can propose a different split; the first proposal with a majority wins. Each proposal shows a pie chart. |
| **Sell Artwork** | Title, price, an optional share for the art program, and a pie chart of the agreed split that updates as you type. |
| **Marketplace** | Ongoing and Listed tabs; BUY or Sold Out. Tap an artwork's picture or **see details** to open it. Buyers don't see locations. |
| **Buy Artwork** | Price, version history, a **Where your money goes** pie chart, and billing address. *No payment is taken, and the address isn't saved.* |
| **Item Sold** | Pie chart and the amount each person receives. |
| **Account** | Your profile and earnings, accounts on this device (or sign out on the server version), **Role: Painter or Buyer**, **Artworks you bought**, **Appearance** (automatic, light, dark), **Language** (English or Español), privacy notes, and demo controls. |

**Roles:** when someone first opens the app they choose **Painter (seller)** or **Buyer**. Buyers only see the marketplace, artwork histories and the buy screens. Scanning a QR code as a buyer opens the artwork's sale page, or its history if it isn't for sale yet. Switch anytime under **Account → Role (demo)**.

**Español:** the whole interface is translated, and so are the sample artworks' titles and descriptions. A native speaker should review the wording before you present. Names, chat messages and anything people type stay as written.

The center scan button opens the camera and reads an artwork's QR code on its own. **Take a photo instead** reads it from a picture, and you can also type the code.

## Demo mode (for presenting)

All three demo artworks are at **41 Cooper Square** (pin **D** on the map, showing "3"). Their codes are the same on every device:

| Code | Artwork | Starts as |
| --- | --- | --- |
| DEMO-1 | D1: Blank Canvas | Completely blank: visitors add the first layer |
| DEMO-2 | D2: Cooper Square Mosaic | In progress, 3 sessions |
| DEMO-3 | D3: East Village Skyline | Nearly finished, 6 sessions, sale vote open |

The other locations are **A** Tompkins Square Park (2 artworks), **B** Bryant Park, **C** Brooklyn Bridge Park and **E** Marcus Garvey Park (1 each).

**Printable QR codes** are in `demo/demo-qr-codes.pdf`: page 1 has all three, and pages 2 to 4 have one large code each. Each code opens `https://teresacofresi.github.io/EID/?canvas=DEMO-n`, with the in-app scanner or the iPhone Camera app.

**Visitor workflow:** find 41 Cooper Square on the map → scan the QR code → **Request to Join** (demo artworks approve automatically after about 4 seconds, with no on-screen note saying so; the approval appears in the bell) → **Start a session** → **END** and photograph the artwork → see the history. On Demo 3, a visitor can also vote to sell and on the split. The sample teammates vote along automatically, so the sale can be completed and bought.

**Starting memberships:** new nicknames and guests start as members of **A1** (Garden of Shared Hands) and **C** (Riverwalk Chalk Pavilion). The demo artworks always need a request and approval.

**Between visitors:** **Account → Reset the demo** puts every artwork back to its starting state. Visitors' sessions, photos, messages, votes, sales and new artworks are removed. Nicknames stay. **Continue as Guest Painter** lets each visitor start without typing a name.

## Shared server (optional)

By default everything is saved on each device. To share artworks, photos, chats and approvals between everyone, with sign-in required, follow **SETUP-SERVER.md**. It uses a free Supabase project and the `supabase-setup.sql` script, then two lines in `index.html`.

## Put it on GitHub Pages

### Option A: in the browser (no command line)

1. Sign in at [github.com](https://github.com) and click **New repository**. Name it (for example `collaborative-arts`), set it to **Public**, and click **Create repository**.
2. On the new repo page, click **uploading an existing file**. If your repo already has files, use **Add file → Upload files** instead.
3. Unzip the download, open the folder, select **everything inside it** (including the `icons` folder), and drag it onto the page. Click **Commit changes**.
4. Go to **Settings → Pages**. Set **Source** to *Deploy from a branch*, choose **main** and **/ (root)**, and click **Save**.
5. After a minute or two, your link appears there: `https://YOUR-USERNAME.github.io/REPO-NAME/`

**Updating an existing repo:** use **Add file → Upload files**, drag in the new files (same names replace the old ones), and click **Commit changes**.

### Option B: command line

```bash
cd collaborative-arts
git init
git add .
git commit -m "Collaborative Arts prototype"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/REPO-NAME.git
git push -u origin main
```

## Use it on an iPhone

Open your GitHub Pages link in **Safari**, tap **Share → Add to Home Screen**. It opens full screen like an app and works offline after the first visit. iOS keeps the home-screen app's storage separate from Safari's, so pick one and stick with it.

## Run it on your laptop

- Open your GitHub Pages link in Chrome, Safari or Edge (the webcam works there), or
- run `python3 -m http.server` in this folder and go to `http://localhost:8000`.

Double-clicking `index.html` also works, but without the webcam, offline mode or link QR codes.

## Privacy

- Painters use nicknames, never full real names.
- Every photo is re-saved by the app, which strips its location and camera data, and painters confirm there are no people in it.
- Locations are only for public artworks. Never enter a home or shelter address.

## Prototype limits

- **Data stays on one device.** Artworks saved on an iPhone don't appear on a laptop or anyone else's phone. A real version needs a shared, secured database.
- **No real payments.**
- Clearing the browser's website data deletes everything in the app.
- The map, QR reader, QR code images and the Poppins font load from public sites (unpkg, jsDelivr, cdnjs, Google Fonts). Map tiles come from CARTO (Positron style) using a free API key set in `CARTO_KEY` near the map code in `index.html`; if CARTO tiles fail, the app falls back to OpenStreetMap tiles (no key), then to a simple drawn map. Keep the credit line in the map corner. The key is visible to anyone who views the page, which is normal for map keys; don't reuse it elsewhere. Map tiles aren't cached for offline use.
- **Offline**, the app still works, but the street map and the live QR reader need a connection. Without them, it shows a simple drawn map, and you can type artwork codes.
- In the Claude preview, the drawn map and photo-only scanning are shown, because Claude blocks outside map images and live camera access.

## Files

```
index.html             The whole app (HTML, CSS and JavaScript in one file)
manifest.webmanifest   Name, colors and icons for "Add to Home Screen"
sw.js                  Saves the app for offline use
icons/                 App icons
demo/                  Printable demo QR codes (PDF and PNG)
supabase-setup.sql     Database setup script for the shared server (optional)
SETUP-SERVER.md        Step-by-step guide to turning on the shared server
.nojekyll              Tells GitHub Pages to serve the files as-is
```
