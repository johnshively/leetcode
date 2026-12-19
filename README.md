LeetCode trainer

A practice tool for coding interviews. It works through a fixed 30-problem plan, times each attempt, gives hints in words rather than code, and brings back problems I needed help with until I can solve them alone. Progress syncs live between devices.

Live: https://johnshively.github.io/leetcode/ (sign-in is limited to my account)

What it does
Picks the next problem: the most overdue redo comes first, then the next untried problem in the plan.
Times each attempt: a warning at 25 minutes and a prompt to stop at 30. The timer survives a page reload.
Hints in words: three per problem, shown one at a time and never as code, plus a short note on when each pattern applies.
Honest logging: I record the result, my time and space complexity, and the key idea in my own words. Opening a hint rules out logging the attempt as solved without help. The target complexity is only shown after I log.
Spaced redos:
Result	Comes back
Needed the full solution	After 2 days
Solved with a hint or look-up	After 3 days
Solved without help	Once, after 14 days

A problem only counts as solved if its latest attempt needed no help.

Progress: problems solved out of 30, the weekly pace needed to finish by the deadline, days practised this week, and solved rate and help rate by topic.
Warm-up: a one-line Python recall drill, checked as I type it.
End-of-plan check: two unseen mediums drawn at random, 35 minutes each, no hints. The result decides whether I move on or repeat a topic.
How it works
GitHub Pages (static page)  <-->  Supabase
  site/index.html                   Postgres table: docs
  site/config.js                    Row-level security: own rows only
                                    Realtime: changes pushed to open pages
                                    Auth: email sign-in links
No build step or backend server. The page is one HTML file that talks to Supabase directly from the browser.
One row per problem. Each row holds that problem's attempts as JSON. Solved status, redo dates and progress are worked out from the attempts, never stored, so they can't drift out of step.
Security comes from Postgres, not the key. The anon key in config.js is public by design. Row-level security means a signed-in user can only read and write rows with their own user id, and a visitor who isn't signed in sees nothing. New sign-ups are switched off.
Live sync. The page subscribes to changes on its own rows and reloads them when another device saves. It also refreshes when the tab comes back into focus.
Device-only state. The running timer and any half-filled form are kept in the browser, so a reload doesn't lose them, but they don't sync.
Tech

HTML, CSS and plain JavaScript · Supabase (Postgres, Auth, Realtime) · GitHub Pages · GitHub Actions

Repo layout
Path	What it is
site/index.html	The whole app: problem data, scheduling rules and interface
site/config.js	Supabase project URL and public key
supabase/schema.sql	Table, row-level security policy and realtime setup
.github/workflows/deploy.yml	Checks the config and the script, then deploys to Pages
Deployment

Every push to master runs the workflow:

Check: fails if config.js still has placeholders or holds a secret key, and makes sure the page's script parses.
Deploy: publishes site/ to GitHub Pages.

It can also be run by hand from the Actions tab.

Run your own copy
Create a free Supabase project, then run supabase/schema.sql in its SQL Editor.
Copy the project URL and the anon or publishable key into site/config.js. Never use the service_role or secret key.
Push to GitHub and set Settings > Pages > Source to GitHub Actions. If your branch isn't master, add its name to branches in the workflow.
In Supabase, open Authentication > URL Configuration and set the Site URL and a Redirect URL to your Pages address.
Open the site, sign in with the emailed link (once on each device), then turn off new sign-ups under Authentication > Sign In / Providers.

To run it locally, serve the site folder, for example with cd site && python -m http.server 8000, and add http://localhost:8000/ to the Supabase redirect URLs.

Limits
Supabase pauses free projects after about a week without use. Restoring one takes a click and keeps the data.
Supabase's built-in email only sends a few sign-in links an hour.
The problem list and hints are in the page's source, so anyone reading the repo can see them, including the problems held back for the end-of-plan check.
Next
Tests for the scheduling rules, run in the workflow
Export the log as CSV
Move the problem list into its own JSON file
More stages after the first 30: trees, graphs and dynamic programming
