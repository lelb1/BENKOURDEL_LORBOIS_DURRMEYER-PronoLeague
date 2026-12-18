CREATE DATABASE IF NOT EXISTS prono_league
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE prono_league;

-- 1. TABLE USER

CREATE TABLE `user` (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    passwordHash VARCHAR(255) NOT NULL,
    role ENUM('USER', 'ADMIN') NOT NULL DEFAULT 'USER',
    createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. TABLE LEAGUE

CREATE TABLE league (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    invitationCode VARCHAR(255) NOT NULL UNIQUE,
    createdBy BIGINT NOT NULL,
    createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_league_creator
        FOREIGN KEY (createdBy) REFERENCES `user`(id)
);

-- 3. TABLE MATCH

CREATE TABLE `match` (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    teamName VARCHAR(255) NOT NULL,
    opponentName VARCHAR(255) NOT NULL,
    venue ENUM('HOME', 'AWAY', 'NEUTRAL') NOT NULL,
    kickoffUtc DATETIME NOT NULL,
    teamScore INT,
    opponentScore INT
);

-- 4. TABLE LEAGUE_MEMBER

CREATE TABLE league_member (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    league_id BIGINT NOT NULL,
    joinedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_member_user
        FOREIGN KEY (user_id) REFERENCES `user`(id),

    CONSTRAINT fk_member_league
        FOREIGN KEY (league_id) REFERENCES league(id),

    CONSTRAINT uk_league_member UNIQUE (user_id, league_id)
);

-- 5. TABLE PREDICTION

CREATE TABLE prediction (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    league_id BIGINT NOT NULL,
    match_id BIGINT NOT NULL,
    predictedTeamScore INT NOT NULL,
    predictedOpponentScore INT NOT NULL,
    createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_prediction_user
        FOREIGN KEY (user_id) REFERENCES `user`(id),

    CONSTRAINT fk_prediction_league
        FOREIGN KEY (league_id) REFERENCES league(id),

    CONSTRAINT fk_prediction_match
        FOREIGN KEY (match_id) REFERENCES `match`(id)
);

-- 6. TABLE LEAGUE_MATCH

CREATE TABLE league_match (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    league_id BIGINT NOT NULL,
    match_id BIGINT NOT NULL,

    CONSTRAINT fk_league_match_league
        FOREIGN KEY (league_id) REFERENCES league(id),

    CONSTRAINT fk_league_match_match
        FOREIGN KEY (match_id) REFERENCES `match`(id),

    CONSTRAINT uk_league_match UNIQUE (league_id, match_id)
);
