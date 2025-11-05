-- Creating A Database spotify_db
DROP DATABASE IF EXISTS spotify_db;

CREATE DATABASE spotify_db;



-- Creating Table

CREATE TABLE spotify
(
Artist VARCHAR(255),
Track VARCHAR(255),
Album VARCHAR(255),
Album_type VARCHAR(50),
Danceability FLOAT,
Energy FLOAT,
Loudness FLOAT,	
Speechiness	FLOAT,
Acousticness FLOAT,	
Instrumentalness FLOAT,	
Liveness FLOAT,
Valence	FLOAT,
Tempo FLOAT,
Duration_min FLOAT,
Title VARCHAR(255),	
Channel	VARCHAR(50),
View BIGINT,
Likes BIGINT,
Comment	BIGINT,
Licensed BOOLEAN,
official_video BOOLEAN,
Stream BIGINT,
EnergyLiveness FLOAT,
most_playedon VARCHAR(50)
);


SELECT *
FROM spotify;

