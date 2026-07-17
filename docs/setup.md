
* Mysql setup to handle imports (infile behaviour)

1. First, make sure you have initialized the proper mysql cli session to handle imports. The following command allows this:

mysql --local-infile=1 -u user_name -p

2. Second, make sure that the session initialized is properly using the infile config:

SHOW VARIABLES LIKE 'local_infile';


3. Third, use the following syntax to import the desired files:

LOAD DATA LOCAL INFILE 'file.csv' INTO TABLE table_name FIELDS TERMINATED BY ','  OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;

If everything is fine, you will received the following example message:

Query OK, 2604 rows affected (0.14 sec)
Records: 2604  Deleted: 0  Skipped: 0  Warnings: 0



4. As an alternative, this fullfills the desired objective in a single line but requires more careful with the parameters: 

mysqlimport --local-infile=1 --fields-terminated-by=',' --lines-terminated-by='\n' --ignore-lines=1 -u user_name -p database_name file.csv


