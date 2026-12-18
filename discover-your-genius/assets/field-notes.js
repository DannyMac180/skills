// Inline once after the form. Keep its data-field-notes ID unique and stable.
(() => {
  const find = selector => document.querySelector(selector);
  const form = find("form[data-field-notes]");
  const statement = form.elements.namedItem("statement");
  const note = form.elements.namedItem("note");
  const original = statement.defaultValue;
  const comparison = document.createElement("details");
  const summary = document.createElement("summary");
  summary.textContent = "Compare with the statement in this file";
  const source = document.createElement("p");
  source.textContent = original;
  comparison.append(summary, source);
  form.prepend(comparison);

  const status = find("[data-status]");
  const list = find("[data-entries]");
  const mirror = find("[data-statement]");
  const id = form.dataset.fieldNotes;
  const key = "creative-portrait.v1." + id;
  let entries = [], previous = null, local = true;

  function reflect() {
    comparison.hidden = statement.value === original;
    if (mirror) mirror.textContent = statement.value;
  }

  function temporary(reason) {
    local = false;
    find("[data-warning]").textContent = reason +
      " Changes stay in this tab only. Export Markdown before closing.";
  }

  try {
    if (!id.trim()) throw Error();
    previous = localStorage.getItem(key);
    if (previous !== null) {
      const data = JSON.parse(previous);
      if (("original" in data && typeof data.original !== "string") ||
          typeof data.statement !== "string" || typeof data.draft !== "string" ||
          !Array.isArray(data.entries) || !data.entries.every(e =>
            typeof e.text === "string" && typeof e.date === "string" &&
            new Date(e.date).toISOString() === e.date)) throw Error();
      // A new edition can replace an untouched default, never a reader's edit.
      statement.value = data.statement === data.original ? original : data.statement;
      note.value = data.draft;
      entries = data.entries;
    }
  } catch {
    temporary("Could not read local notes. Existing data was left untouched.");
  }

  function persist() {
    if (!local) return;
    try {
      if (localStorage.getItem(key) !== previous) {
        temporary("Notes changed elsewhere. This tab won’t overwrite them.");
        return;
      }
      const next = JSON.stringify({original, statement: statement.value, draft: note.value, entries});
      localStorage.setItem(key, next);
      previous = next;
    } catch {
      temporary("Local storage is unavailable or full.");
    }
  }

  function render() {
    reflect();
    list.replaceChildren();
    for (const entry of entries) {
      const item = document.createElement("li");
      const when = document.createElement("time");
      when.dateTime = entry.date;
      when.textContent = new Date(entry.date).toLocaleString();
      const body = document.createElement("p");
      body.style.whiteSpace = "pre-wrap";
      body.style.overflowWrap = "anywhere";
      body.textContent = entry.text;
      item.append(when, body);
      list.append(item);
    }
  }

  form.addEventListener("input", () => {
    reflect();
    persist();
    status.textContent = local ? "Changes saved in this browser." : "";
  });

  form.addEventListener("submit", event => {
    event.preventDefault();
    if (!note.value.trim()) {
      status.textContent = "Write a reflection before saving a note.";
      note.focus();
      return;
    }
    entries.unshift({date: new Date().toISOString(), text: note.value});
    note.value = "";
    persist();
    render();
    status.textContent = local ? "Note saved in this browser." : "Note added to this tab.";
  });

  find("[data-export]").addEventListener("click", () => {
    // Indented code keeps even HTML, Markdown images and transclusions literal.
    const literal = text => text.split(/\r\n?|\n/).map(line => "    " + line).join("\n");
    const blocks = ["# Creative portrait", "## Statement", literal(statement.value)];
    if (note.value.trim()) blocks.push("## Unfinished note", literal(note.value));
    for (const entry of entries) blocks.push("## " + entry.date, literal(entry.text));
    const link = document.createElement("a");
    link.href = URL.createObjectURL(new Blob([blocks.join("\n\n") + "\n"], {type: "text/markdown;charset=utf-8"}));
    link.download = "field-notes-" + new Date().toISOString().slice(0, 10) + ".md";
    document.body.append(link);
    link.click();
    link.remove();
    setTimeout(() => URL.revokeObjectURL(link.href), 10000);
  });

  render();
  form.hidden = false;
  find("[data-export]").hidden = false;
})();
