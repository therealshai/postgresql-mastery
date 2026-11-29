CREATE TABLE users(
    id SERIAL PRIMARY KEY ,
    username VARCHAR(50)
);

INSERT INTO users(username)
VALUES ('monanhan93'),
('shaii.exe'),
('si93onis'),
('pferrer'),
('99stroman');

SELECT * FROM users;
--
-- DELETE FROM users where id=3;

-- SELECT * FROM users;

-- INSERT INTO users(username)
-- VALUES ('si93onis');


-- SELECT * FROM users;


-- PHOTOS TABLE
CREATE TABLE photos (
    id SERIAL PRIMARY KEY ,
    url VARCHAR(200),

    user_id INTEGER REFERENCES users(id)
);

INSERT INTO photos(url, user_id)
VALUES ('https://img1.png', 4),
('https://img12.png', 3),
('https://img123.png', 4),
('https://img1234.png', 1),
('http:/one.jpg', 4),
('http:/two.jpg', 1),
('http:/25.jpg', 1),
('http:/36.jpg', 1),
('http:/754.jpg', 2),
('http:/35.jpg', 3),
('http:/256.jpg', 4);

SELECT * FROM photos;

-- Find all photos created by user with iD 4

SELECT * from photos 
WHERE user_id =4;

-- list all photos with details about the user for each

SELECT * from photos 
INNER JOIN users ON users.id = photos.user_id;

-- drop table : photos 
-- ON DELETE CASCADE -> constraint on FK 
-- if we delete user id =1 , then all the photos with user_id of 1 will get deleted

DROP TABLE photos;

-- PHOTOS TABLE
CREATE TABLE photos (
    id SERIAL PRIMARY KEY ,
    url VARCHAR(200),

    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE 
);

INSERT INTO photos(url, user_id)
VALUES ('https://img1.png', 4),
('https://img12.png', 3),
('https://img123.png', 4),
('https://img1234.png', 1),
('http:/one.jpg', 4),
('http:/two.jpg', 1),
('http:/25.jpg', 1),
('http:/36.jpg', 1),
('http:/754.jpg', 2),
('http:/35.jpg', 3),
('http:/256.jpg', 4);

-- DELETE FROM users WHERE id =1;
-- SELECT * FROM users; -- user 1 got deleted


-- ON DELETE SET NULL 
-- the photos table where user - 4 is referenced 
-- all of those rows will be "NULL" / nothing / no value 
DROP TABLE photos;
CREATE TABLE photos (
    id SERIAL PRIMARY KEY ,
    url VARCHAR(200),

    user_id INTEGER REFERENCES users(id) ON DELETE SET NULL 
);

INSERT INTO photos(url, user_id)
VALUES ('https://img1.png', 4),
('https://img12.png', 3),
('https://img123.png', 4),
('https://img1234.png', 1),
('http:/one.jpg', 4),
('http:/two.jpg', 1),
('http:/25.jpg', 1),
('http:/36.jpg', 1),
('http:/754.jpg', 2),
('http:/35.jpg', 3),
('http:/256.jpg', 4);

--DELETE FROM users WHERE id = 4;
-- revert back tables 
SELECT * FROM users;
SELECT * FROM photos;












