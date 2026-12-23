SET FOREIGN_KEY_CHECKS=0;
DELETE FROM users;

INSERT INTO users (user_id, email, role, password) VALUES
(1, 'admin1@moodmap.ru', 'admin', '12345'),
(2, 'admin2@moodmap.ru', 'admin', '12345'),
(3, 'user1@moodmap.ru', 'user', '12345'),
(4, 'user2@moodmap.ru', 'user', '12345');

SET FOREIGN_KEY_CHECKS=1;
