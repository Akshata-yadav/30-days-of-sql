CREATE TABLE hotels (
    HotelID INT PRIMARY KEY,
    HotelName VARCHAR(100),
    City VARCHAR(50),
    HotelRating DECIMAL(2,1)
);

INSERT INTO hotels VALUES
(101, 'Taj Palace', 'Mumbai', 5.0),
(102, 'Grand Hyatt', 'Pune', 4.5),
(103, 'The Oberoi', 'Delhi', 5.0),
(104, 'Lemon Tree', 'Bangalore', 4.0),
(105, 'ITC Grand', 'Chennai', 4.8),
(106, 'Radisson Blu', 'Hyderabad', 4.2);

CREATE TABLE roombookings (
    BookingID INT PRIMARY KEY,
    HotelID INT,
    RoomType VARCHAR(50),
    NumberOfNights INT,
    BookingAmount DECIMAL(10,2),
    FOREIGN KEY (HotelID) REFERENCES Hotels(HotelID)
);

INSERT INTO roombookings VALUES
(1, 101, 'Deluxe', 2, 12000),
(2, 102, 'Suite', 3, 24000),
(3, 101, 'Standard', 1, 5000),
(4, 103, 'Deluxe', 4, 32000),
(5, 104, 'Suite', 2, 18000),
(6, 103, 'Standard', 2, 14000),
(7, 105, 'Deluxe', 3, 27000),
(8, 102, 'Standard', 1, 7000);

select * from hotels;
select * from roombookings;

---Display hotel names along with their booking IDs.
select h.HotelName , b.BookingID from hotels h inner join roombookings b 
on h.HotelID = b.HotelID;

---Display all hotel names and their room types, including hotels that have no bookings.
select h.HotelName , b.RoomType from hotels h left outer join roombookings b 
on h.HotelID = b.HotelID;

----Display all booking IDs along with their respective hotel names.
select h.HotelName , b.BookingID from hotels h right outer join roombookings b 
on h.HotelID = b.HotelID;

----Display all hotels and their booking details, including unmatched records from both tables.
select h.HotelName , b.BookingID from hotels h full outer join roombookings b 
on h.HotelID = b.HotelID;

---