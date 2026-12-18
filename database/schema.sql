-- Pond Management System: planned database schema (draft)

CREATE TABLE users (
  user_id       INT PRIMARY KEY AUTO_INCREMENT,
  name          VARCHAR(100) NOT NULL,
  email         VARCHAR(100) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role          ENUM('owner', 'worker') NOT NULL,
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ponds (
  pond_id        INT PRIMARY KEY AUTO_INCREMENT,
  owner_id       INT NOT NULL,
  name           VARCHAR(50) NOT NULL,
  area_acres     DECIMAL(6,2),
  species        VARCHAR(50),
  stocking_date  DATE,
  stocking_count INT,
  FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

CREATE TABLE water_quality_logs (
  log_id      INT PRIMARY KEY AUTO_INCREMENT,
  pond_id     INT NOT NULL,
  recorded_by INT,
  log_date    DATETIME NOT NULL,
  ph          DECIMAL(4,2),
  dissolved_oxygen DECIMAL(5,2),
  temperature DECIMAL(5,2),
  FOREIGN KEY (pond_id) REFERENCES ponds(pond_id),
  FOREIGN KEY (recorded_by) REFERENCES users(user_id)
);

CREATE TABLE feed_logs (
  feed_id     INT PRIMARY KEY AUTO_INCREMENT,
  pond_id     INT NOT NULL,
  feed_date   DATE NOT NULL,
  quantity_kg DECIMAL(8,2) NOT NULL,
  cost        DECIMAL(10,2),
  FOREIGN KEY (pond_id) REFERENCES ponds(pond_id)
);

CREATE TABLE harvests (
  harvest_id   INT PRIMARY KEY AUTO_INCREMENT,
  pond_id      INT NOT NULL,
  harvest_date DATE NOT NULL,
  total_kg     DECIMAL(10,2),
  avg_weight_g DECIMAL(6,2),
  FOREIGN KEY (pond_id) REFERENCES ponds(pond_id)
);

CREATE TABLE alert_settings (
  setting_id INT PRIMARY KEY AUTO_INCREMENT,
  pond_id    INT NOT NULL,
  min_do     DECIMAL(5,2),
  min_ph     DECIMAL(4,2),
  max_ph     DECIMAL(4,2),
  FOREIGN KEY (pond_id) REFERENCES ponds(pond_id)
);
