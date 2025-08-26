const express = require("express");
const cors = require("cors");
const bodyParser = require("body-parser");
const Database = require("better-sqlite3");

const app = express();
const db = new Database("./artvision.db");

app.use(cors());
app.use(bodyParser.json());

// Get all links
app.get("/api/links", (req, res) => {
  const rows = db.prepare("SELECT * FROM Links ORDER BY OrderIndex, LinkID").all();
  res.json(rows);
});

// Add new link
app.post("/api/links", (req, res) => {
  const { Title, URL, CreatedBy } = req.body;
  const stmt = db.prepare("INSERT INTO Links (Title, URL, CreatedBy) VALUES (?, ?, ?)");
  const info = stmt.run(Title, URL, CreatedBy || "user");
  res.json({ LinkID: info.lastInsertRowid });
});

// Mark as done
app.patch("/api/links/:id", (req, res) => {
  const { id } = req.params;
  const { IsDone } = req.body;
  db.prepare("UPDATE Links SET IsDone = ? WHERE LinkID = ?").run(IsDone ? 1 : 0, id);
  res.json({ success: true });
});

// Delete link
app.delete("/api/links/:id", (req, res) => {
  const { id } = req.params;
  const { password, DeletedBy, Reason } = req.body;
  if (password !== "01024531452") {
    return res.status(403).json({ error: "Invalid password" });
  }

  const link = db.prepare("SELECT * FROM Links WHERE LinkID = ?").get(id);
  if (!link) return res.status(404).json({ error: "Not found" });

  db.prepare(`INSERT INTO DeletedLogs (LinkID, Title, URL, DeletedBy, Reason) 
              VALUES (?, ?, ?, ?, ?)`)
    .run(link.LinkID, link.Title, link.URL, DeletedBy || "user", Reason || "");

  db.prepare("DELETE FROM Links WHERE LinkID = ?").run(id);

  res.json({ success: true });
});

const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
