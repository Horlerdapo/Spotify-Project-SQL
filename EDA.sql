-- EDA

-- delecting data where energy is 0

SELECT *
FROM spotify
WHERE  energy = 0;

DELETE FROM spotify
WHERE energy = 0;
