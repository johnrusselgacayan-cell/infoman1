-- ToolShare Week 17
-- Reviewed base schema
-- Target: MySQL 8.0+ compatible
-- Run against a newly created, empty project database.
-- This file intentionally does not DROP existing objects.

CREATE TABLE `storagelocation` (
  `location_code` varchar(20) NOT NULL,
  `description` varchar(150) NOT NULL,
  PRIMARY KEY (`location_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `member` (
  `member_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `membership_start_date` date NOT NULL,
  PRIMARY KEY (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `certification` (
  `certification_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`certification_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `tool` (
  `tool_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `purchase_date` date NOT NULL,
  `location_code` varchar(20) NOT NULL,
  PRIMARY KEY (`tool_id`),
  KEY `fk_tool_location` (`location_code`),
  CONSTRAINT `fk_tool_location`
    FOREIGN KEY (`location_code`)
    REFERENCES `storagelocation` (`location_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `membercertification` (
  `member_id` int NOT NULL,
  `certification_id` int NOT NULL,
  `completion_date` date NOT NULL,
  PRIMARY KEY (`member_id`, `certification_id`),
  KEY `fk_member_cert_certification` (`certification_id`),
  CONSTRAINT `fk_member_cert_certification`
    FOREIGN KEY (`certification_id`)
    REFERENCES `certification` (`certification_id`),
  CONSTRAINT `fk_member_cert_member`
    FOREIGN KEY (`member_id`)
    REFERENCES `member` (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `toolcertification` (
  `tool_id` int NOT NULL,
  `certification_id` int NOT NULL,
  PRIMARY KEY (`tool_id`, `certification_id`),
  KEY `fk_tool_cert_certification` (`certification_id`),
  CONSTRAINT `fk_tool_cert_certification`
    FOREIGN KEY (`certification_id`)
    REFERENCES `certification` (`certification_id`),
  CONSTRAINT `fk_tool_cert_tool`
    FOREIGN KEY (`tool_id`)
    REFERENCES `tool` (`tool_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `borrowing` (
  `member_id` int NOT NULL,
  `tool_id` int NOT NULL,
  `borrow_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  PRIMARY KEY (`member_id`, `tool_id`, `borrow_date`),
  KEY `fk_borrowing_tool` (`tool_id`),
  CONSTRAINT `fk_borrowing_member`
    FOREIGN KEY (`member_id`)
    REFERENCES `member` (`member_id`),
  CONSTRAINT `fk_borrowing_tool`
    FOREIGN KEY (`tool_id`)
    REFERENCES `tool` (`tool_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
