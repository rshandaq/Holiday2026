# Holiday2026
Holiday Party 2026 Files

---

A single-page invitation site for a Minute to Win It party on Saturday, December 19, 2026 at 7:30 PM.

## Edit the details
Open `index.html` and change the values in the `PARTY` block near the top of the file (date, time, location, host, dress code, prize, and so on).

## Publish with GitHub Pages
1. Create a new repository on GitHub (for example `welcome-2027`).
2. Upload all files in this folder (`index.html`, `README.md`, `.nojekyll`).
3. Go to **Settings → Pages**, set **Source** to *Deploy from a branch*, choose `main` and `/ (root)`, then save.
4. After a minute or two, your site is live at `https://<your-username>.github.io/<repo-name>/`.

## RSVPs
By default, RSVPs are saved only in the browser that submitted them. To receive responses, set `rsvpEndpoint` in the `PARTY` block to a form or backend URL that accepts JSON POST requests.

## Tap game leaderboard (Supabase)
1. Create a free project at https://supabase.com.
2. In **SQL Editor**, run the contents of `supabase-setup.sql`.
3. In **Project Settings -> API**, copy the **Project URL** and the **anon public** key.
4. Paste both into `PARTY.leaderboard` in `index.html`. The anon key is meant to be public; the table's rules only let guests read scores and add scores within limits.
5. To remove a bad score, open **Table Editor -> scores** in Supabase and delete the row.
