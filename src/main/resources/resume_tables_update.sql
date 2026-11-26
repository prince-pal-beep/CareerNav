-- Run this ONLY if you already created the database with the older schema.sql.
-- (Select your database first: USE career_nav;  or  USE defaultdb;)

-- ---------- Resume features ----------
CREATE TABLE IF NOT EXISTS resumes (
  user_id    INT PRIMARY KEY,
  headline   VARCHAR(150),
  summary    TEXT,
  phone      VARCHAR(30),
  location   VARCHAR(100),
  linkedin   VARCHAR(200),
  portfolio  VARCHAR(200),
  updated_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS resume_items (
  item_id      INT AUTO_INCREMENT PRIMARY KEY,
  user_id      INT NOT NULL,
  section      ENUM('EXPERIENCE','EDUCATION','PROJECT','CERTIFICATION') NOT NULL,
  title        VARCHAR(150) NOT NULL,
  organization VARCHAR(150),
  period_text  VARCHAR(60),
  details      TEXT,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS resume_files (
  user_id      INT PRIMARY KEY,
  file_name    VARCHAR(255) NOT NULL,
  content_type VARCHAR(100) NOT NULL,
  file_size    INT NOT NULL,
  file_data    MEDIUMBLOB NOT NULL,
  uploaded_on  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

