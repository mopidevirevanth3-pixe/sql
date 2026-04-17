create database hoster_db;
use hoster_db;

create table user_info (user_id CHAR(4) PRIMARY KEY,userName VARCHAR(20) not null UNIQUE,phone_number BIGINT UNIQUE CHECK(phone_number BETWEEN 1000000000 AND 9999999999),
    dob DATE NOT NULL CHECK (dob BETWEEN '2000-01-01' AND '2015-12-31'),country VARCHAR(10) DEFAULT 'India');
desc user_info;

INSERT INTO user_info VALUES ('H001','chinnu',9876501111,'2002-06-12','India');
INSERT INTO user_info VALUES ('H002','kush',9123402222,'2003-09-18','India');
INSERT INTO user_info VALUES ('H003','Harish',9988703333,'2001-11-25','India');
INSERT INTO user_info VALUES ('H004','koushi',9871204444,'2004-02-14','India');
INSERT INTO user_info VALUES ('H005','karthi',9765405555,'2005-08-21','India');
INSERT INTO user_info VALUES ('H006','Dev',9345606666,'2006-12-30','India');
INSERT INTO user_info VALUES ('H007','Nithi',9234507777,'2007-03-17','India');
INSERT INTO user_info VALUES ('H008','Suresh',9123908888,'2008-07-09','India');
INSERT INTO user_info VALUES ('H009','Bhargav',9012309999,'2009-10-11','India');
INSERT INTO user_info VALUES ('H010','Shasanth',9898701112,'2010-05-05','India');
INSERT INTO user_info VALUES ('H011','David',9789602223,'2011-09-29','India');
INSERT INTO user_info VALUES ('H012','rahul',9678503334,'2012-01-13','India');
INSERT INTO user_info VALUES ('H013','Thilak',9567404445,'2013-06-22','India');
INSERT INTO user_info VALUES ('H014','ramesh',9456305556,'2014-04-01','India');
INSERT INTO user_info VALUES ('H015','Rakhi',9345206667,'2015-12-15','India');
select * from user_info;

create table msg_info(message_id int primary key,user_name varchar(20) not null unique,test_message varchar(100) not null,send boolean not null,user_id char(4),
foreign key(user_id) references user_info(user_id));
desc msg_info;

INSERT INTO msg_info VALUES (1,'ServerAdmin','Server is running',1,'H001');
INSERT INTO msg_info VALUES (2,'CloudUser','Cloud deployed',1,'H002');
INSERT INTO msg_info VALUES (3,'HostMaster','Maintenance mode',0,'H003');
INSERT INTO msg_info VALUES (4,'DomainUser','DNS updated',1,'H004');
INSERT INTO msg_info VALUES (5,'WebOwner','Website live',1,'H005');
INSERT INTO msg_info VALUES (6,'DataManager','Backup pending',0,'H006');
INSERT INTO msg_info VALUES (7,'NetAdmin','Network stable',1,'H007');
select * from msg_info;

create table posts_info (post_id INT PRIMARY KEY,post_content VARCHAR(200) NOT NULL,post_date DATE NOT NULL,user_id CHAR(4),FOREIGN KEY (user_id) REFERENCES user_info(user_id));
desc posts_info;

INSERT INTO posts_info VALUES (301,'Server Update','2024-03-01','H001');
INSERT INTO posts_info VALUES (302,'Cloud Migration','2024-03-02','H002');
INSERT INTO posts_info VALUES (303,'System Upgrade','2024-03-03','H003');
INSERT INTO posts_info VALUES (304,'DNS Change','2024-03-04','H004');
INSERT INTO posts_info VALUES (305,'Website Launch','2024-03-05','H005');
INSERT INTO posts_info VALUES (306,'Database Backup','2024-03-06','H006');
INSERT INTO posts_info VALUES (307,'Network Check','2024-03-07','H007');
INSERT INTO posts_info VALUES (308,'Storage Update','2024-03-08','H008');
INSERT INTO posts_info VALUES (309,'Security Patch','2024-03-09','H009');
INSERT INTO posts_info VALUES (310,'Server Logs','2024-03-10','H010');
INSERT INTO posts_info VALUES (311,'Deployment Done','2024-03-11','H011');
INSERT INTO posts_info VALUES (312,'Firewall Update','2024-03-12','H012');
INSERT INTO posts_info VALUES (313,'System Monitor','2024-03-13','H013');
INSERT INTO posts_info VALUES (314,'Support Ticket','2024-03-14','H014');
INSERT INTO posts_info VALUES (315,'Cloud Sync','2024-03-15','H015');
select * from posts_info;

CREATE TABLE comments_info (comment_id INT PRIMARY KEY,comment_text VARCHAR(150) NOT NULL,post_id INT,user_id CHAR(4),FOREIGN KEY (post_id) REFERENCES posts_info(post_id),
    FOREIGN KEY (user_id) REFERENCES user_info(user_id));
desc comments_info;

INSERT INTO comments_info VALUES (1,'Server stable',301,'H002');
INSERT INTO comments_info VALUES (2,'Migration successful',302,'H003');
INSERT INTO comments_info VALUES (3,'Upgrade completed',303,'H004');
INSERT INTO comments_info VALUES (4,'DNS working fine',304,'H005');
INSERT INTO comments_info VALUES (5,'Website looks good',305,'H006');
INSERT INTO comments_info VALUES (6,'Backup verified',306,'H007');
INSERT INTO comments_info VALUES (7,'Network optimized',307,'H008');
select * from comments_info;

CREATE TABLE friends_info (friend_id INT PRIMARY KEY,user_id CHAR(4),friend_user_id CHAR(4),status VARCHAR(10) DEFAULT 'accepted');
desc friends_info;

INSERT INTO friends_info VALUES (1,'H001','H002','accepted');
INSERT INTO friends_info VALUES (2,'H003','H004','accepted');
INSERT INTO friends_info VALUES (3,'H005','H006','accepted');
INSERT INTO friends_info VALUES (4,'H007','H008','accepted');
INSERT INTO friends_info VALUES (5,'H009','H010','accepted');
INSERT INTO friends_info VALUES (6,'H011','H012','accepted');
INSERT INTO friends_info VALUES (7,'H013','H014','accepted');
INSERT INTO friends_info VALUES (8,'H015','H001','accepted');
INSERT INTO friends_info VALUES (9,'H002','H003','accepted');
INSERT INTO friends_info VALUES (10,'H004','H005','accepted');
INSERT INTO friends_info VALUES (11,'H006','H007','accepted');
INSERT INTO friends_info VALUES (12,'H008','H009','accepted');
INSERT INTO friends_info VALUES (13,'H010','H011','accepted');
INSERT INTO friends_info VALUES (14,'H012','H013','accepted');
INSERT INTO friends_info VALUES (15,'H014','H015','accepted');
select * from friends_info;

CREATE TABLE friend_requests (request_id INT PRIMARY KEY,sender_id CHAR(4),receiver_id CHAR(4),request_status VARCHAR(10) DEFAULT 'pending',FOREIGN KEY (sender_id) REFERENCES user_info(user_id),
    FOREIGN KEY (receiver_id) REFERENCES user_info(user_id));
desc friend_requests;

INSERT INTO friend_requests VALUES (1,'H001','H003','pending');
INSERT INTO friend_requests VALUES (2,'H002','H004','pending');
INSERT INTO friend_requests VALUES (3,'H005','H007','pending');
INSERT INTO friend_requests VALUES (4,'H006','H008','pending');
INSERT INTO friend_requests VALUES (5,'H009','H011','pending');
INSERT INTO friend_requests VALUES (6,'H010','H012','pending');
INSERT INTO friend_requests VALUES (7,'H013','H015','pending');
select * from friend_requests;

