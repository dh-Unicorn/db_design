use db_design

select * from assignment3_clients
select * from assignment3_fee
select * from assignment3_kinds
select * from assignment3_orders
select * from assignment3_product
select * from assignment3_shippers
select * from assignment3_purchase
select * from assignment3_orderlist
select * from assignment3_belong
select * from assignment3_manufacturer


delete from assignment3_shippers
delete from assignment3_orders
delete from assignment3_fee
delete from assignment3_purchase
delete from assignment3_orderlist
delete from assignment3_belong
delete from assignment3_manufacturer
delete from assignment3_clients
delete from assignment3_kinds
delete from assignment3_product

--初始化运费阶梯收费表
INSERT INTO assignment3_fee(regulation,price,lower_bound ,upper_bound )
VALUES (1, 10, 0, 60);
INSERT INTO assignment3_fee(regulation,price,lower_bound ,upper_bound )
VALUES (2, 12, 60, 1000);
INSERT INTO assignment3_fee(regulation,price,lower_bound ,upper_bound )
VALUES (3, 22, 1000, 4000);

