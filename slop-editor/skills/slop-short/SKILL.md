---
name: slop-short
description: Edit a tweet, Substack Note, or short post for clarity, scroll-stop pull, compression, and voice.
disable-model-invocation: true
---

# Slop Short

Fast, chat-native editing loop for short-form writing (tweets, X threads, Substack Notes, LinkedIn posts under ~250 words). Edit only a user-supplied rough draft or take; if given only a bare topic, ask in one line for a dirty 1–4 sentence draft and stop.

1. **One-idea & cold-context check.**
   - **Back-translate** the single sharpest claim in one plain sentence.
   - **Split check:** Flag if two or more ideas compete for space—name the stronger one and what to spin off.
   - **Cold-reader gap:** Flag any insider reference or missing premise a cold reader in a fast feed would miss.
2. **Scroll-stop & template-slop audit.**
   - Judge **line 1** honestly: does it earn a stop, or clear its throat?
   - Flag short-form template slop (*"Here's the thing:"*, *"Most people don't realize..."*, *"It's not X, it's Y."*, forced mic-drop endings).
3. **Ruthless compression.**
   - State exact before/after counts (`words` and `chars`).
   - Show a compressed cut hitting **−30% to −50%**—targeting **≤ 280 chars** (tweet) or **≤ 3 lines above the "See more" fold** (Substack Note)—exposing the load-bearing words.
4. **Offer 3–4 structural riffs.** Present contrasting shapes as raw material to steal from:
   - **Deadpan observation** — state the insight flatly without selling it.
   - **Lead with the punch** — put the conclusion or tension in line 1.
   - **Concrete first** — open with a specific scene, number, or example.
   - **Aphorism** — compress the whole thought into one memorable line.
5. **Stop for the author.** Note `/slop-variations` (one stubborn line) or `/slop-play` (bolder language) if they want another pass.
