-- Create tables
CREATE TABLE IF NOT EXISTS Links (
  LinkID INTEGER PRIMARY KEY AUTOINCREMENT,
  Title TEXT NOT NULL,
  URL TEXT NOT NULL,
  CreatedAt TEXT DEFAULT (datetime('now')),
  CreatedBy TEXT,
  IsDone INTEGER DEFAULT 0,
  OrderIndex INTEGER DEFAULT 0,
  Notes TEXT
);

CREATE TABLE IF NOT EXISTS DeletedLogs (
  LogID INTEGER PRIMARY KEY AUTOINCREMENT,
  LinkID INTEGER,
  Title TEXT,
  URL TEXT,
  DeletedBy TEXT,
  DeletedAt TEXT DEFAULT (datetime('now')),
  Reason TEXT
);

-- Insert initial data
INSERT INTO Links (Title, URL, CreatedBy) VALUES
('Vida Clinic Clients Sheet', 'https://docs.google.com/spreadsheets/d/1KLrd0-9TcMi99WgQt5R6gcjwd8x7FthSOOQem_4EDBY/edit?usp=sharing', 'system'),
('Vida Clinic Campaigns Sheet', 'https://docs.google.com/spreadsheets/d/1j63IG22QP-W5YNGwIRgaxn2YbNWUfh6jsOMbzaNP42c/edit?usp=sharing', 'system'),
('ART VISSION Campaigns Sheet', 'https://docs.google.com/spreadsheets/d/1n00W_wR3DcfdFB9085A8TsDo3ZJpdfPlkHhZo8Nb0ww/edit?gid=610296099#gid=610296099', 'system'),
('Haitham Omran Campaigns Sheet', 'https://docs.google.com/spreadsheets/d/16GHV2DZKm87nhwd_iVag2bKZuD6L7c7YzfPsjoMQY5g/edit?usp=sharing', 'system'),
('Dr. Amira Campaigns Sheet', 'https://docs.google.com/spreadsheets/d/1UFeoc6m3tS_emuVrwXMc5jssn8PnJm2BP-w-K0JubsA/edit?gid=610296099#gid=610296099', 'system'),
('Gannet Masr Campaigns Sheet', 'https://docs.google.com/spreadsheets/d/1EzsbElZqk_W78Uj6OQTnpe_6H0XPBSWiJtg6aIOHRBI/edit?usp=sharing', 'system');
