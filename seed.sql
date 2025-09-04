USE `test`;

DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `email_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `permissions` enum('admin','viewer') NOT NULL DEFAULT 'admin',
  `created_at` int NOT NULL,
  `updated_at` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email_address`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- However if 'permissions' column is nullable the code does work?

CREATE TABLE `admin2` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `email_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `permissions` enum('admin','viewer') DEFAULT 'admin',
  `created_at` int NOT NULL,
  `updated_at` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email_address`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `admin` (`name`, `email_address`, `permissions`, `created_at`, `updated_at`) VALUES
('John Admin', 'john@example.com', 'admin', UNIX_TIMESTAMP(), UNIX_TIMESTAMP()),
('Jane Viewer', 'jane@example.com', 'viewer', UNIX_TIMESTAMP(), UNIX_TIMESTAMP()),
('Bob Manager', 'bob@example.com', 'admin', UNIX_TIMESTAMP(), UNIX_TIMESTAMP()),
('Alice Monitor', 'alice@example.com', 'viewer', UNIX_TIMESTAMP(), UNIX_TIMESTAMP());


INSERT INTO `admin2` (`name`, `email_address`, `permissions`, `created_at`, `updated_at`) VALUES
('John Admin', 'john@example.com', 'admin', UNIX_TIMESTAMP(), UNIX_TIMESTAMP()),
('Jane Viewer', 'jane@example.com', 'viewer', UNIX_TIMESTAMP(), UNIX_TIMESTAMP()),
('Bob Manager', 'bob@example.com', 'admin', UNIX_TIMESTAMP(), UNIX_TIMESTAMP()),
('Alice Monitor', 'alice@example.com', 'viewer', UNIX_TIMESTAMP(), UNIX_TIMESTAMP());
