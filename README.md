# Collaborative Arts Documentation

A working prototype app for **documenting collaborative art**. Painters find an artwork, ask to join, log painting sessions with a photo at the end of each one, and browse the artwork's version history. When the piece is done, the team votes to sell it, lists it in a marketplace, and the proceeds are split by each person's contribution.

Built for EID 101 at The Cooper Union, from the midterm report *Documenting the Process of Collaborative Arts* (Teresa Cofresi, Jiwon Choi, Ben Koljenovic, Hanjun Oh), with stakeholder Mauricio Higuera. The design follows the team's [Lovable prototype](https://collaborative-arts.lovable.app/).

It runs in a web browser on iPhone and laptop: a phone layout with bottom tabs on small screens, and a desktop layout with a sidebar, a wide map and two-column screens on large ones. It has no server and no accounts. Everything, photos included, is stored on the device in the browser's own storage.

## Screens

| Screen | What works |
| --- | --- |
| **Home** (Book tab) | Your works, a search bar, a preview of your team chats, and **+ Start a new artwork**. The bell shows join requests, approvals and sell votes. |
| **Explore Nearby** (Map tab) | A real, zoomable map of New York City with a pin for every artwork. Search by keyword or location; tap a pin for a preview card. On desktop, a list of artworks sits beside the map. |
| **Details** | Latest photo, collaborators, description, tags, Google Maps link, **Show on map**, and **Request to Join**. Whoever started an artwork can **Move pin** by tapping the map. |
| **Request Approved** | Opens from the bell once the artwork's creator approves you. Shows the progress, the QR code, and a start button. |
| **Start a Session** | Live timer with START and END, notes that post to the team chat, and the chat itself. |
| **End a Session** | Camera viewfinder. On iPhone it opens the camera; on a laptop it uses the webcam, or you can choose a file. You must confirm no people are in the photo. |
| **View History** | Swipe through every version, newest to original, with who painted it, how long, their notes, and **Credits**. |
| **Team Chat** | Messages plus **Request to sell**, which starts a vote. Selling unlocks when every collaborator approves. |
| **Sell Artwork** | Title, contributions (%) based on time painted, base price, and an optional share kept for the art program. |
| **Marketplace** | Ongoing and Listed tabs; BUY or Sold Out. |
| **Buy Artwork** | Price, version history link, and billing address. *No payment is taken, and the address isn't saved.* |
| **Item Sold** | The amount each collaborator receives. |

The center QR button (or **Scan QR code** in the desktop sidebar) opens the camera. Point it at an artwork's QR code and the app reads it on its own and opens that artwork. **Take a photo instead** reads the code from a picture, and you can also type the code. The browser asks for camera permission the first time. Scanning a printed QR code with the iPhone Camera app also opens the artwork directly.

The sample artworks are pinned at public places chosen for the demo: Cooper Square, Bryant Park, Brooklyn Bridge Park and Marcus Garvey Park. The app loads them and four sample painters (John, Emily, Maya, Liam) the first time it opens. Tap your avatar (top right on Home or Map) to switch painters on a shared device, which is how you can try the approve and vote steps alone. **Erase everything** in that menu resets the app.

## Demo mode (for presenting)

Three demo artworks are built into the app, with the same codes on every device. They're pinned around Cooper Union:

| Code | Artwork | Location | Starts as |
| --- | --- | --- | --- |
| DEMO-1 | Blank Canvas | Cooper Square (Peter Cooper Park) | Completely blank: visitors add the first layer |
| DEMO-2 | Astor Place Mosaic | Astor Place (by the Alamo cube) | In progress, 3 sessions |
| DEMO-3 | East Village Skyline | 41 Cooper Square | Nearly finished, 6 sessions, sell vote open |

**Printable QR codes** are in `demo/demo-qr-codes.pdf`. Page 1 has all three codes; pages 2 to 4 have one large code each, to post next to each artwork. `demo/demo-qr-codes.png` is an image of page 1. Each code opens `https://teresacofresi.github.io/EID/?canvas=DEMO-n`. They work with the in-app scanner and with the iPhone Camera app. You can also show them on screen from **Demo QR codes** on the Home checklist.

**The full workflow a visitor goes through:**
1. **Find it:** Home shows a "Try the demo" checklist. **Open the map** zooms to the three demo pins.
2. **Scan:** tap the scan button (or use the phone's Camera app) and point it at the Blank Canvas QR code.
3. **Request to join:** on demo artworks, the creator "approves" automatically after about 4 seconds. A notification appears in the bell, and the artwork shows "Your request was approved!"
4. **Start a session:** add a note, tap START.
5. **End and photograph:** tap END, take a photo of the artwork, confirm no people are in it, and save.
6. **History:** the artwork's history shows every version, newest to the original blank canvas. **Play** steps through them like a time-lapse.

**Starting memberships:** every new nickname or Guest Painter starts as a member of A (Garden of Shared Hands) and C (Riverwalk Chalk Pavilion). Demo 1, 2 and 3 always need a request and approval. The sample painters (John, Emily, Maya, Liam) are already on the demo teams, so for the demo use a Guest Painter rather than switching to a sample painter.

**Between visitors:** tap your avatar → **Reset the 3 demo artworks** (the Blank Canvas becomes blank again and the checklist clears). **Continue as Guest Painter** on the welcome screen lets each visitor start without typing a name.

**Shared device vs. own phones:** each device keeps its own copy. If visitors scan with their own phones, each builds their own history on the Blank Canvas. For several people to add layers to the same canvas, use one shared device at your table.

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
.nojekyll              Tells GitHub Pages to serve the files as-is
```
