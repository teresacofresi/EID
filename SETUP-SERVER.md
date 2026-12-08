# Turning on the shared server (Supabase)

Right now the app keeps everything on each device. These steps connect it to a free Supabase project, so everyone shares the same artworks, sessions, photos, chats and approvals, and only signed-in people can see them.

Until you finish step 5, the app keeps working exactly as before, on each device.

## 1. Create a Supabase project (about 5 minutes)

1. Go to [supabase.com](https://supabase.com) and sign up (GitHub sign-in works).
2. Click **New project**. Give it a name (for example `collaborative-arts`), choose a strong database password (you won't need it in the app), and pick the region **East US**.
3. Wait a minute or two while it sets up.

## 2. Run the setup script

1. In your project, open **SQL Editor** (left sidebar) → **New query**.
2. Open `supabase-setup.sql` from this folder, copy all of it, paste it in, and click **Run**.
3. You should see "Success". It's safe to run again later if needed.
4. **If you ran an older version of this script before,** run this one again. It updates the reset and split-voting functions.

This creates the tables, the security rules (only signed-in people can read or change anything), the photo storage, and live updates.

## 3. Turn on sign-in methods

In **Authentication → Sign In / Providers**:

- **Allow anonymous sign-ins: on.** This powers **Continue as Guest Painter**.
- **Email: on** (it usually is by default). This powers **Email me a sign-in link**.

**Before a live demo:** guest sign-ins are rate-limited per network address. At an event where everyone is on the same Wi-Fi, raise that limit under **Authentication → Rate Limits** (look for anonymous users), or some visitors won't be able to sign in.

Supabase's built-in email sender only allows a few emails per hour, so for demos use **Guest Painter**.

## 4. Set the website address

In **Authentication → URL Configuration**:

- **Site URL:** `https://teresacofresi.github.io/EID/`
- **Redirect URLs:** add `https://teresacofresi.github.io/EID/**`

This makes the email sign-in link open your site.

## 5. Connect the app

1. In **Project Settings → API Keys** (or **API**), copy:
   - the **Project URL** (looks like `https://abcdefgh.supabase.co`, sometimes shown under **Data API**)
   - the **publishable** key (starts with `sb_publishable_`) or the legacy **anon public** key
   - **Never use the secret / service_role key.** It bypasses all the security rules.
2. Open `index.html` and find these two lines near the top of the script:

   ```js
   const SUPABASE_URL='';
   const SUPABASE_KEY='';
   ```

   Paste your values between the quotes, for example:

   ```js
   const SUPABASE_URL='https://abcdefgh.supabase.co';
   const SUPABASE_KEY='sb_publishable_...';
   ```

3. Save, then upload `index.html` to GitHub.

**Test it first (recommended):** on your computer, make a folder named `beta`, put the edited `index.html` inside it, and drag the `beta` folder into your repo with **Add file → Upload files**. It'll be at `https://teresacofresi.github.io/EID/beta/` while the main site keeps working as before. When you're happy, upload the same `index.html` to the main folder.

## What happens the first time

- Everyone sees a sign-in screen: **Continue as Guest Painter** or **Email me a sign-in link**.
- The first person to sign in sets up the shared sample and demo artworks. This takes about 20 seconds, once.
- After that, everything anyone does appears for everyone, live: new artworks, join requests in the creator's bell, approvals, sessions, photos and chat.
- The demo artworks (1, 2, 3) still approve join requests automatically after a few seconds. Real artworks need a real approval from the person who created them.
- **Account → Reset the demo** resets everything **for everyone** (all visitors' sessions, photos, messages, votes, sales and new artworks). Nicknames stay.
- On a shared device, use **Account → Sign out** between visitors.

## Good to know

- **Free plan pauses:** a free Supabase project pauses after about a week with no activity. Open the app (or the Supabase dashboard) a day or two before you present, and un-pause it from the dashboard if needed.
- **Security level:** this is prototype-level security. Signed-in people can't read anything without signing in, can't edit or delete other people's sessions, messages or profiles, and can't delete other people's artworks. Any signed-in person *can* edit artwork details (that's what lets joining and voting work), so for a real launch you'd want stricter rules on that.
- **Photos** are re-saved on the phone first (which removes location and camera data), then uploaded to a private storage bucket that only signed-in people can view.
- **To go back to device-only mode,** clear the two lines in `index.html` again.
