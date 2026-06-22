USE sakila;

DELIMITER $$
CREATE PROCEDURE GetCustomer()
BEGIN
	SELECT * FROM CUSTOMER
    WHERE STORE_ID = 2
    ORDER BY FIRST_NAME;
END$$
DELIMITER ;

CALL GetCustomer();

DELIMITER $$
CREATE PROCEDURE GetCustomerStoreID1 (in storeID int, out totCust int)
BEGIN
	DECLARE newTotCust INT;
    SELECT *
    FROM CUSTOMER
    WHERE STORE_ID = storeID;
    
    select count(*)
    INTO newTotCust
    FROM customer
    WHERE store_id = storeID;
    
    set totCust = newTotCust;
    
END$$
delimiter ;

CALL GetCustomerStoreID1 (2, @totalCust);
SELECT @totalCust;



delimiter $$
create procedure star (in countryID int, out starPriv int)
begin
	declare cntCity int;
    select count(city_id)
		into cntCity
        from city
        where country_id = countryID;
	if cntCity >= 9 then
		set starPriv = 5;
	elseif cntCity > 4 and cntCity < 9 then 
		set starPriv = 3;
	else
		set starPriv = 1;
	end if;
end$$

set @country = 3;
call star(@country, @starPrivilege);
select @country, @starPrivilege;



use sakila;

DELIMETER $$

CREATE PROCEDURE CountCustByStore(IN x INT, INOUT y INT)
BEGIN
    SELECT COUNT(*)
    INTO y
    FROM customer
    WHERE store_id = x;
    
END $$
DELIMITER ;

SET @y = 0;
CALL CountCustByStore(2, @y);
SELECT @y;





