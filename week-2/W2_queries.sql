-- Query 1: List all customers from Germany
SELECT FirstName, LastName, City, Country
FROM Customer
WHERE Country = 'Germany';

-- Query 2: List tracks longer than 5 minutes
SELECT Name, Milliseconds
FROM Track
WHERE Milliseconds > 300000;

-- Query 3: Top 10 longest tracks
SELECT Name, Milliseconds
FROM Track
ORDER BY Milliseconds DESC
LIMIT 10;

-- Query 4: Count customers in each country
SELECT Country, COUNT(*) AS TotalCustomers
FROM Customer
GROUP BY Country
ORDER BY TotalCustomers DESC;

-- Query 5: Total sales amount by billing country
SELECT BillingCountry, ROUND(SUM(Total), 2) AS TotalSales
FROM Invoice
GROUP BY BillingCountry
ORDER BY TotalSales DESC;

-- Query 6: Countries with total sales above 100
SELECT BillingCountry, ROUND(SUM(Total), 2) AS TotalSales
FROM Invoice
GROUP BY BillingCountry
HAVING SUM(Total) > 100
ORDER BY TotalSales DESC;

-- Query 7: Show each invoice with the customer name
SELECT Customer.FirstName, Customer.LastName, Invoice.InvoiceId, Invoice.Total
FROM Invoice
INNER JOIN Customer ON Invoice.CustomerId = Customer.CustomerId
ORDER BY Invoice.Total DESC;

-- Query 8: Show each track with its genre name
SELECT Track.Name AS TrackName, Genre.Name AS GenreName
FROM Track
INNER JOIN Genre ON Track.GenreId = Genre.GenreId;

-- Query 9: List all artists and their albums, including artists with no album
SELECT Artist.Name AS ArtistName, Album.Title AS AlbumTitle
FROM Artist
LEFT JOIN Album ON Artist.ArtistId = Album.ArtistId
ORDER BY Album.Title;

-- Query 10: Invoices with a total higher than the average invoice total
SELECT InvoiceId, CustomerId, Total
FROM Invoice
WHERE Total > (SELECT AVG(Total) FROM Invoice)
ORDER BY Total DESC;

-- SQL Murder Mystery Solution
-- Run on mystery.knightlab.com (uses the mystery database, not Chinook)
SELECT person.id, person.name
FROM drivers_license
INNER JOIN person
  ON person.license_id = drivers_license.id
INNER JOIN facebook_event_checkin
  ON person.id = facebook_event_checkin.person_id
WHERE drivers_license.height BETWEEN 65 AND 67
  AND drivers_license.hair_color = 'red'
  AND drivers_license.car_make = 'Tesla'
  AND drivers_license.car_model = 'Model S'
  AND facebook_event_checkin.event_name = 'SQL Symphony Concert'
  AND facebook_event_checkin.date BETWEEN 20171201 AND 20171231
GROUP BY person.id, person.name
HAVING COUNT(*) = 3;
-- Result: 99716, Miranda Priestly (mastermind)
-- The murderer was Jeremy Bowers (67318)
