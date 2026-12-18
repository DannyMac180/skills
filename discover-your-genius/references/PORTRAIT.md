# An interactive touchstone

Use after the person has responded to the reading and requested a portrait. Work from the corrected Markdown touchstone. If the scope of personal material or private output location is undecided, settle that with them first. For a reader who declined a name, let their own sentence be the title. Use a fresh file unless they explicitly request an update.

## Design around one real image

Choose the image or craft they gave you and make it do something meaningful. If their craft is arranging a piece of music, let them bring in the parts one at a time and hear or see what changes. If it's mending, let them trace the seams between their examples. Derive a new interaction from their process each time. A generic chart of invented scores would imply precision you don't have.

Create one self-contained HTML document. Put their editable statement and any chosen name at its center. Let the person explore all five steps. Each should reveal a moment or a question grounded in their experience and an action to try. Give the competing explanation, neglected thread and day-seven check a visible place. Include a quick way back to the whole portrait.

Use readable typography, strong contrast, responsive layouts, keyboard-operable controls, visible focus and reduced-motion support. Make the words useful even if the graphic or JavaScript fails. Keep everything offline, including fonts and artwork. Use inline SVG, CSS or canvas. No imports, analytics, network calls or external assets.

## Make it revisitable

Keep the file safe to open. Hide the form and export button until their script is ready so a browser with scripting disabled cannot submit private reflections in the URL. Include only material they want in it. Omit raw archives, unrelated personal information, machine paths and private links. Treat all personal text as data. HTML-escape it in markup, including textarea contents. For dynamic text use textContent or value. Never interpolate it into executable code or innerHTML.

Adapt the following to the design. Keep the selectors, preserve the hidden attribute in CSS, and supply a **new random UUID per portrait** as the form attribute. Retain that UUID on revisions of the same portrait. On an in-place update the helper adopts the revised wording for an untouched statement. If readers edited it locally, their wording wins. They can expand “Compare with the statement in this file” and copy any desired changes into the editor. Export before switching files. Place the statement mirror on a plain text element, not a container with other content.

```html
<p data-statement>Initial statement</p>
<form hidden data-field-notes="REPLACE-WITH-UUID">
  <label>My statement <textarea name="statement">Initial statement</textarea></label>
  <label>What surprised me? <textarea name="note"></textarea></label>
  <button type="submit">Save note</button>
</form>
<p data-status role="status"></p>
<p data-warning role="alert"></p>
<ol data-entries></ol>
<button hidden type="button" data-export>Export Markdown</button>
```

Read [field-notes.js](../assets/field-notes.js) and **inline its entire contents** in a script element at the end of the body. Keep the warning visible. If the helper is missing or cannot be inlined, provide the Markdown version and explain the limitation. Never leave a broken form in the file. Explain that entries and edits live in this browser at this file location, separate from the original HTML. Export Markdown before moving the file or changing browsers. Local storage can be blocked or cleared. The file and exports are unencrypted.

## Check the result

Open the actual file offline in a temporary browser profile if available. Check narrow and wide layouts, keyboard navigation, each step and the way back. Edit the statement, save a sample with angle brackets, reload, and verify the Markdown download includes the text. Confirm the warning and export work with storage blocked. Keep test data out of their copy. Fix any failures. Provide the file and distinguish verified behavior from anything you couldn't test.
