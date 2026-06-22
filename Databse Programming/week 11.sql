USE sakila;

DELIMITER $$
create procedure star (in countryID int, out starPriv int)
begin
	declare cntCity int;
    select count(city_id)
		into cntCity
        from city
        where country_id = countryID;
        
	CASE
		WHEN cntCity >= 9 THEN
			SET starPriv = 5;
		WHEN cntCity > 4 AND cntCity < 9 THEN
			set starPriv = 3;
		else
			set starPriv = 1;
		end case;
	end$$

set @country = 3;
call star(@country, @starPrivilege);
select @country, @starPrivilege;



delimiter $$
create procedure DemoNumbers()
BEGIN 
	DECLARE n INT DEFAULT 1;
    DECLARE str VARCHAR(100) DEFAULT '';
    
    num_loop: LOOP
		if n > 10 THEN 
			LEAVE num_loop; -- stop when n > 10
		END IF;
        
        SET str = CONCAT(str , n , ','); -- add number to string
        SET n = n+1;
        
	END LOOP num_loop;
    SELECT str AS numbers;
END$$

delimiter ; 

CALL DemoNumbers();


delimiter $$ 
create procedure LoopActors()
BEGIN
	declare id INT DEFAULT 1;
    declare fullname VARCHAR(500) DEFAULT '';
    
    actor_loop: LOOP
    
		-- Stop loop when actor_id > 20
        IF id > 20 THEN
			LEAVE actor_loop;
		END IF;
        
        -- skip actors whose last name begin with 'A'
        IF (SELECT last_name FROM actor WHERE actor_id = id) LIKE 'A%' THEN
			SET id = id +1; -- MUST increment before iterate
            ITERATE actor_loop;
		END IF;
        
        -- add actor to string
        SET fullname = CONCAT(
			fullname,
            (SELECT CONCAT(first_name, ' ', last_name)
			FROM actor WHERE actor_id = id),
            ', '
		);
        
        -- Move to next door
		SET id = id + 1;
	END LOOP actor_loop;
    
    SELECT  fullname AS actors_list;
END$$

DELIMITER ;

CALL LoopActors();



CREATE TABLE calendars (
    id INT AUTO_INCREMENT,
    fulldate DATE UNIQUE,
    day TINYINT NOT NULL,
    month TINYINT NOT NULL,
    quarter TINYINT NOT NULL,
    year INT NOT NULL,
    PRIMARY KEY (id)
);

delimiter $$
create procedure InsertCalendar(dt DATE)
BEGIN
	INSERT INTO calendars(
		fulldate,
        day,
        month,
        quarter,
        year
	)
    VALUES (
		dt,
        EXTRACT(DAY FROM dt),
        EXTRACT(MONTH FROM dt),
        EXTRACT(QUARTER FROM dt),
        EXTRACT(YEAR FROM dt)
        );
END$$

DELIMITER ;

DELIMITER $$

create procedure LoadCalendars(
	startDate DATE,
    day INT
    )
BEGIN
	
    DECLARE counter INT DEFAULT 1;
    DECLARE dt DATE DEFAULT startDate;
    
    WHILE counter <= day DO
		CALL InsertCalendar(dt);
        SET counter = counter +1;
        SET dt = DATE_ADD(dt, INTERVAL 1 day);
        
	END WHILE;
END$$

DELIMITER ;

CALL LoadCalendars('2019-01-01', 13);
SELECT * FROM calendars;


#exercise

delimiter $$
create procedure CountCustomerByStore(IN storeID INT, INOUT customerCount INT)
BEGIN
	DECLARE totalCust INT DEFAULT 0;
    SELECT COUNT(*)
    INTO totalCust
    FROM customer
    WHERE store_id = storeID;
    
    SET customerCount = totalCust;
    
END$$
DELIMITER ; 

SET @custCount = 0;
CALL CountCustomerByStore(1, @custCount);
SELECT @custCount AS TotalCustomers;


#stored function
use classicmodels;

DELIMITER $$
CREATE FUNCTION CustomerLevel(
	credit DECIMAL(10,2)
)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
	DECLARE customerLevel VARCHAR(20);
    
    IF credit > 50000 THEN
		SET customerLevel = 'PLATINUM';

	ELSEIF (credit >= 10000 AND credit <= 50000) THEN
		SET customerLevel = 'GOLD';

	ELSEIF credit < 10000 THEN
		SET customerLevel = 'SILVER';
	END IF;

		-- return the customer level
		RETURN customerLevel;
END$$
DELIMITER ;

SELECT
	customerName,
    CustomerLevel(creditlimit)
FROM
	customers
ORDER BY
	customerName;
    



#execrise
DELIMITER $$

CREATE FUNCTION CountOrdersByCustomer(custNo INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE totalOrders INT DEFAULT 0;

    SELECT COUNT(*) 
    INTO totalOrders
    FROM orders
    WHERE customerNumber = custNo;

    RETURN totalOrders;
END$$	

DELIMITER ;

SELECT CountOrdersByCustomer(103) AS total_order_for_103;

SELECT
	customerNumber,
	customerName,
    CountOrdersByCustomer(customerNumber) as total_orders
FROM 
	customers
ORDER BY
	total_orders DESC;
    
