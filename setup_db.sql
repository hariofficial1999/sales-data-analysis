
CREATE TABLE IF NOT EXISTS Sales (
    Transaction_ID VARCHAR(20) PRIMARY KEY,
    Date_of_Sale DATE,
    Project_Name VARCHAR(50),
    Builder VARCHAR(50),
    Micro_Market VARCHAR(50),
    Apartment_Type VARCHAR(20),
    Area_Sqft INTEGER,
    Ticket_Price_Cr DECIMAL(10, 2),
    Amenity_Score INTEGER,
    Booking_Status VARCHAR(20),
    Payment_Mode VARCHAR(20),
    Sales_Agent VARCHAR(30),
    Buyer_Age INTEGER,
    Buyer_Gender VARCHAR(10),
    Possession_Status VARCHAR(20)
);

INSERT INTO Sales (Transaction_ID, Date_of_Sale, Project_Name, Builder, Micro_Market, Apartment_Type, Area_Sqft, Ticket_Price_Cr, Amenity_Score, Booking_Status, Payment_Mode, Sales_Agent, Buyer_Age, Buyer_Gender, Possession_Status) VALUES
('TXN_2001', '2025-01-01', 'Prestige Falcon', 'Prestige', 'Whitefield', '3BHK', 1580, 1.45, 9, 'Booked', 'Loan', 'Agent_A', 34, 'Male', 'Ready'),
('TXN_2002', '2025-01-05', 'Brigade Woods', 'Brigade', 'Whitefield', '2BHK', 1150, 0.95, 8, 'Booked', 'Self-Funded', 'Agent_B', 29, 'Female', 'Under Construction'),
('TXN_2003', '2025-01-10', 'Sobha Dream', 'Sobha', 'Sarjapur', '3BHK', 1650, 1.30, 7, 'Pending', 'Cheque', 'Agent_C', 42, 'Male', 'Ready'),
('TXN_2004', '2025-01-15', 'Godrej Aqua', 'Godrej', 'North Bangalore', '2BHK', 1050, 0.85, 6, 'Booked', 'Loan', 'Agent_D', 31, 'Female', 'Under Construction'),
('TXN_2005', '2025-01-20', 'Purva Zenium', 'Puravankara', 'North Bangalore', '3BHK', 1450, 1.10, 8, 'Cancelled', 'Loan', 'Agent_A', 45, 'Male', 'Ready'),
('TXN_2006', '2025-01-25', 'Prestige City', 'Prestige', 'Sarjapur', 'Villa', 3200, 4.20, 10, 'Booked', 'Self-Funded', 'Agent_B', 52, 'Female', 'Ready'),
('TXN_2007', '2025-02-01', 'Brigade Oasis', 'Brigade', 'Devanahalli', 'Plot', 2400, 1.80, 7, 'Booked', 'Loan', 'Agent_C', 38, 'Male', 'Ready'),
('TXN_2008', '2025-02-05', 'Sobha Galera', 'Sobha', 'Whitefield', '4BHK', 2800, 2.90, 9, 'Booked', 'Cheque', 'Agent_D', 40, 'Female', 'Under Construction'),
('TXN_2009', '2025-02-10', 'Godrej Splendour', 'Godrej', 'Whitefield', '2BHK', 1100, 0.90, 6, 'Pending', 'Loan', 'Agent_A', 27, 'Male', 'Ready'),
('TXN_2010', '2025-02-15', 'Prestige Park', 'Prestige', 'Sarjapur', '3BHK', 1700, 1.60, 8, 'Booked', 'Loan', 'Agent_B', 33, 'Female', 'Under Construction');
