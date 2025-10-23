-- Skapar Companies table
CREATE TABLE Companies (
    company_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    country TEXT,
    industry TEXT
);

-- Skapar Stocks table
CREATE TABLE Stocks (
    stock_id INTEGER PRIMARY KEY AUTOINCREMENT,
    symbol TEXT NOT NULL UNIQUE,
    price REAL NOT NULL,
    market_cap REAL,
    company_id INTEGER,
    FOREIGN KEY (company_id) REFERENCES Companies(company_id)
);

-- Data för Companies
INSERT INTO Companies (name, country, industry) VALUES
('Apple Inc', 'USA', 'Technology'),
('Oatly Group AB', 'Sweden', 'Consumer Defensive'),
('Microsoft Corporation', 'USA', 'Technology'),
('Snap Inc', 'USA', 'Communication Services'),
('Taiwan Semiconductor Manufacturing Company Limited', 'Taiwan', 'Technology');

-- Data för Stocks
INSERT INTO Stocks (symbol, price, market_cap, company_id) VALUES
('AAPL', 258.45, 3835, 1),
('OTLY', 15.50, 0.47, 2),
('MSFT', 520.54, 3869, 3),
('SNAP', 7.77, 13.25, 4),
('TSM', 288.88, 1498, 5);

-- För att visa alla företag från USA
SELECT * FROM Companies WHERE country ='USA';

-- För att visa alla aktier som kostar mer än 150
SELECT * FROM Stocks WHERE price >150;

-- För att visa aktiesymbol priset och vilket företag
SELECT Stocks.symbol, Stocks.price, Companies.name AS company_name
FROM Stocks
JOIN Companies ON Stocks.company_id = Companies.company_id;

-- För att ändra priset på en aktie
UPDATE Stocks SET price = 260.00 WHERE symbol = 'AAPL';

-- För att ta bort ett företag och aktien
DELETE FROM Stocks WHERE symbol = 'SNAP';
DELETE FROM Companies WHERE name = 'Snap Inc';