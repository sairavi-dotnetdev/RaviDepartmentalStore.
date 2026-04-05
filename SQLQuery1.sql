create database department_store

create table tbl_products
(
 id int primary key identity (1,1),
 product_name varchar(100),
 quantity int
 )

 insert into tbl_products values ('rice',100)

 create procedure get_products
 as begin
 select * from tbl_products 
 end

 create procedure insert_products
 (
 @product_name varchar(100),
 @quantity int
 )
 as begin
 insert into tbl_products values(@product_name,@quantity)
 end

 insert_products 'dhall',50

 create procedure edit_products
 (
 @id int,
 @product_name varchar(100),
 @quantity int
 )
 as begin
 update tbl_products set product_name=@product_name,
 quantity=@quantity where id=@id
 end


 create procedure delete_products
 (
 @id int
 )
 as begin
 delete from tbl_products where id =@id
 end


 create procedure get_products_id
 (
 @id int
 )
 as begin
 select * from tbl_products where id =@id
 end

 insert_products 'ghee',200