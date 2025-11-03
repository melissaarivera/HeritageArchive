DROP DATABASE IF EXISTS archive;
CREATE DATABASE  IF NOT EXISTS archive;
USE archive;

-- creating a museum table
DROP TABLE IF EXISTS museum;
CREATE TABLE museum (
  museum_id INT primary key auto_increment,
  museum_name varchar(100) DEFAULT NULL,
  museum_location varchar(100) 
) ;

-- insert some branches into museum table
insert into museum(museum_name, museum_location) values
('Museum of Fine Arts', 'Boston, MA'),
('Museum of Modern Arts','New York, NY'),
('Art Institute of Chicago', 'Chicago, IL'),
('National Gallery of Art', 'Washinton, DC'),
('Los Angeles County Museum', 'Los Angeles, CA'),
('USS Midway Museum', 'San Diego, CA'),
('Denver Art Museum', 'Denver, CO');

select *
from museum;

-- creating a library table
DROP TABLE IF EXISTS library;
CREATE TABLE library (
  library_id INT primary key auto_increment,
  library_name varchar(100) DEFAULT NULL,
  location varchar(100) 
) ;

-- insert some branches into library table
insert into library(library_name, location) values
('Boston Public Library', 'Boston, MA'),
('The New York Public Library','New York, NY'),
('Chicago Public Library', 'Chicago, IL'),
('Seattle Center Library', 'Seattle, Washington'),
('Harvard Library', 'Cambridge, MA'),
('Brooklyn Public Library', 'New York City, NY');

select *
from library;

-- creating a Archives table
DROP TABLE IF EXISTS archives;
CREATE TABLE archives (
  archives_id INT primary key auto_increment,
  name varchar(100) DEFAULT NULL
) ;

-- insert some branches into archives table
insert into archives(name) values
('Library of Congress'),
('The French National Archives'),
('Smithsonian Institution Archives'),
('Maryland State Archives'),
('Oregon State Archives'),
('West Virgina State Archives');

select *
from archives;

-- creating a Historical Events table
DROP TABLE IF EXISTS event;
CREATE TABLE events (
  events_id INT primary key auto_increment,
  name varchar(100) DEFAULT NULL,
  description varchar(255),
  location varchar(100) 
) ;

-- insert some branches into events table
insert into events ( name, description, location) VALUES
('Declaration of Indepence', 'This is when the United States declared independence', 'Philidelphia,Pennsylvania'),
('Selma to Montegomery March', 'A march led by Martin Luther King in 1965', 'Selma, Alabama'),
('End of the Slave Trade', 'This is when slavery in America ended', 'United States of America'),
('Harlem Renaissance', 'Cultural revival of African American Music', 'Harlem, Manhanttan, NYC'),
('Montgomery Bus Boycott', 'a political and social protest campaign against the policy of racial segregation', 'Selma, Alabama'),
('Great Migration', 'A movement of six million African Americans out of the rural Southern', 'United States of America');

select *
from events;

-- creating an artifact table
DROP TABLE IF EXISTS artifact;
CREATE TABLE artifact (
  artifact_id INT primary key auto_increment,
  artifact_type varchar(100) CHECK (artifact_type IN ('painting', 'book', 'object')),
  created_by varchar(100) DEFAULT NULL,
  description varchar(100),
  creation_date datetime(4) default now(4),
  museum_id int, -- foreign keys
  library_id int, -- foreign keys
  archives_id int, -- foreign keys
  CONSTRAINT key_foreign FOREIGN KEY (museum_id) REFERENCES museum (museum_id),
  CONSTRAINT key_foreign1 FOREIGN KEY (library_id) REFERENCES library (library_id),
  CONSTRAINT key_foreign2 FOREIGN KEY (archives_id) REFERENCES archives (archives_id)
) ;

-- insert some branches into artifact table
insert into artifact ( artifact_type, created_by, description, creation_date, museum_id, library_id, archives_id)
VALUES
  ('painting', 'Nancy Ajram', 'Beautiful landscape painting', '2023-10-15 09:30:00', 1, NULL, NULL),
  ( 'book', 'Stacey Drew', 'Historical fiction novel', '2023-11-20 14:45:00', NULL, 2, NULL),
  ('object', 'Krissy Teagan', 'Ancient artifact', '1926-09-05 11:00:00', NULL, NULL, 3),
  ('painting', 'Sarah Jones', 'Ancient artifact', '1973-11-05 11:00:00', NULL, NULL, 2),
  ('object', 'Kai Lowe', 'Ancient artifact', '1985-09-05 11:00:00', NULL, NULL, 1),
  ('book', 'Creed OToole', 'Ancient artifact', '1943-09-05 11:00:00', NULL, NULL, 3);

select *
from artifact;

-- these are a series of queries that tests the accuracy and reliability of the database

-- Retrieves all artifacts created after october 1st 2023
SELECT * FROM artifact WHERE creation_date > '2023-10-01';

-- Retrieves events in PA
SELECT * FROM events WHERE location LIKE '%Pennsylvania%';

-- Counts the number of artifacts in the database
SELECT COUNT(*) AS artifact_count FROM artifact;

-- Finds the oldest artifact
SELECT * FROM artifact ORDER BY creation_date ASC LIMIT 1;

-- Retrieves artficat with null library and museum
SELECT * FROM artifact WHERE museum_id IS NULL AND library_id IS NULL;

-- Joins artifacts with libraries
SELECT a.*, l.library_name
FROM artifact a
LEFT JOIN library l ON a.library_id = l.library_id;

-- Joins events with locations

SELECT e.*, m.museum_location
FROM events e
LEFT JOIN museum m ON e.location = m.museum_name;

-- Joins musuems and libraries in the same location
SELECT m.*, l.library_name
FROM museum m
LEFT JOIN library l ON m.museum_location = l.location;

-- joins artists and authors with artifacts
SELECT a.*,
       IF(a.artifact_type IN ('painting', 'book'), a.created_by, NULL) AS artist_or_author
FROM artifact a;

-- joins libraries, muesums, and artifacts
SELECT l.*, m.museum_name, a.description
FROM library l
LEFT JOIN museum m ON l.location = m.museum_location
LEFT JOIN artifact a ON l.library_id = a.library_id;

-- discovers the most popular artifact type
SELECT artifact_type, COUNT(*) AS type_count
FROM artifact
GROUP BY artifact_type
ORDER BY type_count DESC LIMIT 1;

-- calculates the average age of artifacts in days!
SELECT AVG(DATEDIFF(NOW(), creation_date)) AS avg_age_in_days
FROM artifact;

-- finds events with descriptions longer than 50 characters
SELECT * FROM events WHERE LENGTH(description) > 50;

-- Calculates the event with the most words in its description
SELECT *, LENGTH(description) - LENGTH(REPLACE(description, ' ', '')) + 1 AS word_count
FROM events
ORDER BY word_count DESC LIMIT 1;

-- Randomly selects an artifact
SELECT * FROM artifact ORDER BY RAND() LIMIT 1;

-- Counts the number of artifacts by each creator
SELECT created_by, COUNT(*) AS artifact_count
FROM artifact
GROUP BY created_by
ORDER BY artifact_count DESC;


