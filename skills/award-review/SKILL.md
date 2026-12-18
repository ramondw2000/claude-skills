---
name: award-review
description: Score this website the way a web design awards jury (Awwwards, CSS Design Awards) would, using the published Awwwards weights (Design 40%, Usability 30%, Creativity 20%, Content 10%), and list the changes that would raise the score most. Use when asked to rate, judge, grade or score the site, ask whether it could win an award, or ask how it compares to award-winning sites.
argument-hint: "[page or URL, default: the whole public site]"
---

# Award review

Judge the site like an awards jury, give one honest score per criterion, and
say what would move each score. This is a jury simulation, not a code audit:
judge what a visitor sees and feels first, and use the code only to explain
causes.

## What is official vs. ours

Official (awwwards.com/about-evaluation, checked 2026-12-03):
- Weights: Design 40%, Usability 30%, Creativity 20%, Content 10%.
- At least 18 jurors score each site; the 3 scores furthest from the average
  are dropped.
- Honorable Mention: jury score of 6.5 or more.
- Site of the Day: highest-scoring sites of the day; no fixed threshold.
- Developer Award: SOTD winners judged against the Awwwards Developer
  Guidelines; above 7 wins.

Official (cssdesignawards.com/about, checked 2026-12-03):
- Website of the Day: average judge score above about 8.10 (varies).
- Special Kudos: average above 6.

Not published by either site: the scale (treat it as 1 to 10) and what each
criterion covers. The rubric below is our reading of how juries judge, so say
"by this rubric" rather than presenting it as Awwwards' own words.

## Rubric (ours)

**Design (40%)**: composition, grid and spacing rhythm, typography (choice,
scale, line length), colour, imagery quality, consistency between pages,
polish of details (hover, focus, empty and loading states), how it holds up
on mobile.

**Usability (30%)**: can a first-time visitor tell what this is and where to
go without instructions; navigation; speed and perceived speed; responsive
behaviour; accessibility (keyboard, focus, contrast, reduced motion); nothing
broken. A spectacular but slow or confusing site loses to a simpler flawless
one here.

**Creativity (20%)**: an idea that belongs to this site and its owner rather
than a trend applied on top; one memorable moment; interactions that mean
something. Check the "AI-generated design clusters" list in the
`frontend-design` skill: each of those defaults present counts against
originality unless it clearly fits the subject.

**Content (10%)**: clear, specific copy with a real voice; a story about the
person; quality of project write-ups and visuals; no filler or placeholder
text; both languages (NL/EN) equally finished.

Score bands: 9 to 10 rare, SOTD contender; 7 to 8 strong, award-level in
places; 6 to 7 solid professional work, around the Honorable Mention line;
below 6 has visible gaps. Be honest: most good personal sites land 5.5 to
7. Do not inflate.

## Process

**Scope.** Unless the user names a single page, the review covers the whole
site: every public page, not a sample. Build the page list first from the
sitemap (`/sitemap.xml`), the main navigation, pagination (page 2+ of any
list) and pages linked only from other pages (unlisted pages, demos), and
every language version. Every item on the list gets checked; if something is
skipped, the report says so.

1. **Look at it like a juror.** Use the live site if reachable, otherwise
   start it with the `run-site` skill. Use a fresh visitor browser context,
   not a logged-in or admin session, which shows UI visitors never see
   (Playwright `browser.newContext()` from `browser_run_code_unsafe` works).
   First run an automated sweep of every page in the list at 1440 and 390
   wide: HTTP status, console errors, failed requests (4xx/5xx), broken
   images, missing alt, horizontal overflow at 390, h1 count and response
   time. Scroll each page first so lazy-loaded images load. Then take
   full-page screenshots and actually look at every page at both widths, and
   at least the main page types in dark mode if the site has a theme switch.
   Note the first five seconds on the home page in a fresh session (intro or
   boot screens included): what is the first impression?
2. **Use it.** Click through the navigation, switch language, try keyboard
   Tab through the home page, hover interactive elements, check the console
   for errors. Test each interactive control (language switch, search or
   command menu, mobile menu, theme toggle, any demo or media player) by
   hand with the browser tools. If a scripted click seems to do nothing,
   retry by hand before calling it a bug (scripts often click before
   hydration). Time the first request separately from later ones: one slow
   cold hit is not a slow site. Check `prefers-reduced-motion` handling if
   there is motion.
3. **Check causes in code** only for issues you saw, so each finding points
   to a file. For a usability/developer pass, the `web-design-guidelines`
   skill can review specific files.
4. **Score** each criterion, compute the weighted total
   (0.4 D + 0.3 U + 0.2 Cr + 0.1 Co), round to two decimals.
5. **Report** in this shape:

```
## Award review: <site/page>, <date>

Coverage: N pages (list, or "all sitemap URLs + ..."), widths, themes, languages; anything skipped and why.

| Criterion | Weight | Score | Why (one line) |
| Design     | 40% | x.x | ... |
| Usability  | 30% | x.x | ... |
| Creativity | 20% | x.x | ... |
| Content    | 10% | x.x | ... |
| **Total**  |     | **x.xx** | vs. HM line 6.5 / CSSDA WOTD ~8.1 |

### What a juror would notice first
2 to 4 sentences, good and bad.

### Biggest gains
Ranked by weighted points gained per effort. Each: what to change, where
(file:line or page), which criterion, rough score effect.

### Already award-level
What to keep.
```

Keep the score honest and the fixes concrete. Do not change any code as part
of the review; offer to make the top fixes afterwards.
