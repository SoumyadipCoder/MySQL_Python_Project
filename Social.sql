CREATE DATABASE SOCIALMEDIA;
USE SOCIALMEDIA;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50),
    email VARCHAR(100)
);

INSERT INTO users (username, email) VALUES
('rohit', 'rohit@mail.com'),
('simran', 'simran@mail.com'),
('aman', 'aman@mail.com'),
('neha', 'neha@mail.com'),
('kiran', 'kiran@mail.com');


CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    content TEXT,
    posted_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO posts (user_id, content, posted_at) VALUES
(1, 'My first post!', NOW()),
(2, 'Good morning everyone!', NOW()),
(1, 'SQL learning today!', NOW()),
(3, 'Travel diaries!', NOW());

CREATE TABLE likes (
    like_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    post_id INT,
    liked_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (post_id) REFERENCES posts(post_id)
);

INSERT INTO likes (user_id, post_id, liked_at) VALUES
(2, 1, NOW()),
(3, 1, NOW()),
(1, 2, NOW()),
(4, 3, NOW());

CREATE TABLE followers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    follower_id INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (follower_id) REFERENCES users(user_id)
);

INSERT INTO followers (user_id, follower_id) VALUES
(1, 2),
(2, 1),
(3, 1),
(4, 1),
(5, 3);

