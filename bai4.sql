-- Có 2 giải pháp
-- 1 là Dùng alter thay đổi trực tiếp bảng 
-- 2 là tạo thêm 1 cột mới phone_new
-- nên sử dụng phương pháp 2 vì ở đây có tới 2tr bản ghi nếu dùng alter sửa trực tiếp phone thì hệ thống có thể bị khóa trong quá trình xử lý
create database users;
use users;
create table users(
 userId INT primary KEY AUTO_INCREMENT,
 full_name varchar(50) not null ,
 email varchar(50)  unique not null,
 phone int 
 );
 alter table users
 add column phone_new varchar(15);
 update users
 set phone_new=cast(phone as char);
 update users 
 set phone_new=concat('0',phone_new)
 where length(phone_new)=9;
 update users 
 set phone_new=''
 where phone_new is null;
 alter table users
 drop column phone;
 alter table users
 change phone_new phone varchar(15);