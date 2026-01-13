DROP DATABASE IF EXISTS thuchanhss12;
CREATE DATABASE thuchanhss12;
USE thuchanhss12;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
    post_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    content TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT,
    user_id INT,
    content TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(post_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE friends (
    user_id INT,
    friend_id INT,
    status VARCHAR(20) CHECK (status IN ('pending','accepted')),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (friend_id) REFERENCES users(user_id)
);

CREATE TABLE likes (
    user_id INT,
    post_id INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (post_id) REFERENCES posts(post_id)
);
INSERT INTO users(username,password,email) VALUES
('an123','123','an@gmail.com'),
('binh456','123','binh@gmail.com'),
('cuong789','123','cuong@gmail.com'),
('dung111','123','dung@gmail.com');

INSERT INTO posts(user_id,content) VALUES
(1,'Hoc database rat thu vi'),
(1,'Hom nay hoc SQL'),
(2,'Lap trinh Java'),
(3,'Database va MySQL'),
(4,'Hoc backend');

INSERT INTO comments(user_id,post_id,content) VALUES
(2,1,'Hay lam'),
(3,1,'Dung vay'),
(4,2,'Toi cung hoc');

INSERT INTO friends VALUES
(1,2,'accepted'),
(2,1,'accepted'),
(1,3,'accepted'),
(3,1,'accepted');

INSERT INTO likes VALUES
(2,1),(3,1),(4,1),(1,4),(2,4);
INSERT INTO users(username,password,email)
VALUES ('hoa999','123','hoa@gmail.com');

SELECT * FROM users;
CREATE VIEW vw_public_users AS
SELECT user_id, username, created_at
FROM users;

SELECT * FROM vw_public_users;
SELECT * FROM users;
CREATE INDEX idx_users_username ON users(username);

SELECT * FROM users WHERE username = 'an123';
DELIMITER $$

CREATE PROCEDURE sp_create_post(
    IN p_user_id INT,
    IN p_content TEXT
)
BEGIN
    IF EXISTS (SELECT 1 FROM users WHERE user_id = p_user_id) THEN
        INSERT INTO posts(user_id, content)
        VALUES (p_user_id, p_content);
    END IF;
END$$

DELIMITER ;

CALL sp_create_post(1,'Bai viet moi');
CREATE VIEW vw_recent_posts AS
SELECT *
FROM posts
WHERE created_at >= NOW() - INTERVAL 7 DAY;
