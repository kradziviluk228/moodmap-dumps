SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `email` tinytext NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'user',
  `password` tinytext NOT NULL,
  PRIMARY KEY (`user_id`)
);

DELETE FROM users;

INSERT INTO users (user_id, email, role, password) VALUES
(1, 'admin1@moodmap.ru', 'admin', '12345'),
(2, 'admin2@moodmap.ru', 'admin', '12345'),
(3, 'user1@moodmap.ru', 'user', '12345'),
(4, 'user2@moodmap.ru', 'user', '12345');

SET FOREIGN_KEY_CHECKS=1;
