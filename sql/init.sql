CREATE TABLE `steam_profiles` (
  `steamid`                  BIGINT(20) UNSIGNED   NOT NULL,
  `communityvisibilitystate` TINYINT               NOT NULL,
  `profilestate`             TINYINT               NOT NULL,
  `personaname`              VARCHAR(100)          NOT NULL,
  `profileurl`               VARCHAR(255)          NOT NULL,
  `avatar`                   VARCHAR(255)          NOT NULL,
  `avatarmedium`             VARCHAR(255)          NOT NULL,
  `avatarfull`               VARCHAR(255)          NOT NULL,
  `avatarhash`               CHAR(40)              NOT NULL,
  `lastlogoff`               INT(10)    UNSIGNED   NOT NULL,
  `personastate`             TINYINT               NOT NULL,
  `primaryclanid`            BIGINT(20) UNSIGNED   DEFAULT NULL,
  `timecreated`              INT(10)    UNSIGNED   DEFAULT NULL,
  `personastateflags`        SMALLINT              NOT NULL,
  PRIMARY KEY (`steamid`),
  KEY `idx_primaryclanid` (`primaryclanid`)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;



CREATE VIEW lim_profile AS 
    SELECT steamid, profilestate, personaname, lastlogoff, primaryclanid, timecreated, personastateflags 
    FROM steam_profiles

CREATE TABLE user_owned_games (
    appid                      INT(10) UNSIGNED NOT NULL,
    playtime_forever           char(15) NOT NULL,
    playtime_windows_forever   char(15) NOT NULL,
    playtime_mac_forever       char(15) NOT NULL,
    playtime_linux_forever     char(15) NOT NULL,
    playtime_deck_forever      char(15) NOT NULL, 
    rtime_last_played          char(15) NOT NULL,
    steamid                    BIGINT(20) UNSIGNED NOT NULL,
    PRIMARY KEY (appid),
    FOREIGN KEY (steamid) REFERENCES steam_profiles(steamid)
)

CREATE TABLE QUEUE (
	priority 	int NOT NULL,
	appid    	INT(10) unsigned NOT NULL,
    steamid     BIGINT(20) UNSIGNED NOT NULL,
    PRIMARY KEY (priority),
    FOREIGN KEY (steamid) REFERENCES steam_profiles(steamid),
	FOREIGN KEY (appid) REFERENCES user_owned_games(appid)
);


