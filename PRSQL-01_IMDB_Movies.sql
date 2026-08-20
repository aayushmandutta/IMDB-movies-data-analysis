use project_movie_database;
describe directors;
describe movies;
##a)Can you get all data about movies? 
SELECT * FROM movies;
##b)How do you get all data about directors?
describe directors; 
SELECT * FROM directors;
##c)Check how many movies are present in IMDB.
SELECT COUNT(*) AS total_movies FROM movies;
##d)Find these 3 directors: James Cameron ; Luc Besson ; John Woo
SELECT * FROM directors
WHERE name IN ('James Cameron', 'Luc Besson', 'John Woo');
##e)Find all directors with name starting with S.
SELECT * FROM directors
WHERE name LIKE 'S%';
##f)Count female directors.
SELECT COUNT(*) AS female_directors
FROM directors
WHERE gender = 'Female';
##g)Find the name of the 10th first women directors?
SELECT name FROM directors
WHERE gender = 'Female'
ORDER BY id
LIMIT 1 OFFSET 9;

h)What are the 3 most popular movies?	
SELECT title, popularity
FROM movies
ORDER BY popularity DESC
LIMIT 3;
##i)What are the 3 most bankable movies?
SELECT title, revenue
FROM movies
ORDER BY revenue DESC
LIMIT 3;

##j)What is the most awarded average vote since the January 1st, 2000?
SELECT title, vote_average
FROM movies
WHERE release_date >= '2000-01-01'
ORDER BY vote_average DESC
LIMIT 1;

##k)Which movie(s) were directed by Brenda Chapman?
SELECT m.title FROM movies m
JOIN directors d ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';

##l)Which director made the most movies? 
SELECT d.name, COUNT(*) AS total_movies
FROM movies m
JOIN directors d ON m.director_id = d.id
GROUP BY d.name
ORDER BY total_movies DESC
LIMIT 1;

##m)Which director is the most bankable?
SELECT d.name, SUM(m.revenue) AS total_revenue
FROM movies m
JOIN directors d ON m.director_id = d.id
GROUP BY d.name
ORDER BY total_revenue DESC
LIMIT 1;