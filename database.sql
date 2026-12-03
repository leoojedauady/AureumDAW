CREATE DATABASE IF NOT EXISTS aureum_bank CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci; USE aureum_bank;
CREATE TABLE users(id INT AUTO_INCREMENT PRIMARY KEY,username VARCHAR(40) UNIQUE NOT NULL,password_hash VARCHAR(255) NOT NULL,full_name VARCHAR(100) NOT NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE categories(id INT AUTO_INCREMENT PRIMARY KEY,nombre VARCHAR(40) UNIQUE NOT NULL);
CREATE TABLE movements(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT NOT NULL,category_id INT NOT NULL,fecha DATE NOT NULL,descripcion VARCHAR(100) NOT NULL,tipo ENUM('ingreso','gasto') NOT NULL,monto DECIMAL(12,2) NOT NULL CHECK(monto>0),created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,FOREIGN KEY(category_id) REFERENCES categories(id) ON DELETE RESTRICT);
CREATE TABLE movement_audit(id BIGINT AUTO_INCREMENT PRIMARY KEY,movement_id INT NOT NULL,user_id INT NOT NULL,operation ENUM('INSERT','UPDATE','DELETE') NOT NULL,changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,description VARCHAR(100));
CREATE TABLE files(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT NOT NULL,original_name VARCHAR(255) NOT NULL,stored_name VARCHAR(100) NOT NULL UNIQUE,mime_type VARCHAR(80) NOT NULL,description VARCHAR(100),created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE);
INSERT INTO users(username,password_hash,full_name) VALUES('demo','$2y$12$tpMK2Gz191EISvSJjQYo8.mqXFCqjEwZNAA1uS0UBBc32BNChcwQa','Cliente Demo'),('ana','$2y$12$GZBBe1.6NFbVLWd77eII.uTh4Ebu7GBnEdUnk4hEkL1ekOkWzEcFa','Ana López');
INSERT INTO categories(nombre) VALUES('Nómina'),('Alimentos'),('Transporte'),('Servicios'),('Ocio'),('Otros');
CREATE OR REPLACE VIEW v_movimientos_resumen AS SELECT m.id,m.user_id,u.username,m.fecha,m.descripcion,c.nombre categoria,m.tipo,m.monto FROM movements m JOIN users u ON u.id=m.user_id JOIN categories c ON c.id=m.category_id;
DELIMITER $$
CREATE PROCEDURE sp_saldo_usuario(IN p_user_id INT) BEGIN SELECT COALESCE(SUM(CASE WHEN tipo='ingreso' THEN monto ELSE -monto END),0) AS saldo FROM movements WHERE user_id=p_user_id; END$$
CREATE TRIGGER trg_movimiento_insert AFTER INSERT ON movements FOR EACH ROW BEGIN INSERT INTO movement_audit(movement_id,user_id,operation,description) VALUES(NEW.id,NEW.user_id,'INSERT',NEW.descripcion); END$$
CREATE TRIGGER trg_movimiento_update AFTER UPDATE ON movements FOR EACH ROW BEGIN INSERT INTO movement_audit(movement_id,user_id,operation,description) VALUES(NEW.id,NEW.user_id,'UPDATE',NEW.descripcion); END$$
CREATE TRIGGER trg_movimiento_delete AFTER DELETE ON movements FOR EACH ROW BEGIN INSERT INTO movement_audit(movement_id,user_id,operation,description) VALUES(OLD.id,OLD.user_id,'DELETE',OLD.descripcion); END$$
DELIMITER ;
INSERT INTO movements(user_id,category_id,fecha,descripcion,tipo,monto) SELECT 1,id,'2026-11-01','Pago de nómina','ingreso',9500 FROM categories WHERE nombre='Nómina';
INSERT INTO movements(user_id,category_id,fecha,descripcion,tipo,monto) SELECT 1,id,'2026-11-05','Supermercado','gasto',1340.50 FROM categories WHERE nombre='Alimentos';
INSERT INTO movements(user_id,category_id,fecha,descripcion,tipo,monto) SELECT 1,id,'2026-11-10','Recibo de luz','gasto',430 FROM categories WHERE nombre='Servicios';
