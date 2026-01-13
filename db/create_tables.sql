CREATE TABLE movies (
    movieId INT PRIMARY KEY,
    title TEXT,
    genres TEXT
);

CREATE TABLE ratings (
    userId INT,
    movieId INT,
    rating FLOAT,
    timestamp BIGINT
);

CREATE TABLE links (
    movieId INT PRIMARY KEY,
    imdbId TEXT,
    tmdbId TEXT
);

CREATE TABLE tags (
    userId INT,
    movieId INT,
    tag TEXT,
    timestamp BIGINT
);

COPY movies(movieid, title, genres)
FROM '/ml-latest-small/movies.csv'
DELIMITER ','
CSV HEADER;

COPY ratings(userid, movieid, rating, timestamp)
FROM '/ml-latest-small/ratings.csv'
DELIMITER ','
CSV HEADER;

COPY links(movieid, imdbid, tmdbid)
FROM '/ml-latest-small/links.csv'
DELIMITER ','
CSV HEADER;

COPY tags(userid, movieid, tag, timestamp)
FROM '/ml-latest-small/tags.csv'
DELIMITER ','
CSV HEADER;
