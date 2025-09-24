use assignment_3

create table Shippers
(
Sno     int primary key,--运货商id 
Sname   nvarchar(80) unique,--公司名称
Snumber nvarchar(48) unique,--电话
);

create table Clients
(
Cno    nvarchar(10) primary key,--客户id
Cname  nvarchar(80) unique,-- 公司名称
Maname  nvarchar(60) unique ,-- 联系人名称
Mapost  nvarchar(60) unique ,--联系人职务
Csite   nvarchar(120)  ,-- 地址
Ccity  nvarchar(30) unique ,-- 城市
Carea  nvarchar(30) unique ,-- 地区
Ccode  nvarchar(20) unique ,-- 邮政编码
Ccnty  nvarchar(30) unique ,-- 国家
Cnumb  nvarchar(48) unique ,-- 电话
Cfax   nvarchar(48) unique ,-- 传真
);

create table Kinds 
(
Kno int primary key,--类别ID
Kname nvarchar(30) unique,--类别名称
Kexplain ntext not null,--类别说明
Kimage image not null,--类别图片
);

create table Manufacturer
(
Mno int primary key,--供应商id
Mname nvarchar(80) not null, --公司名称
Mattn nvarchar(60) not null, -- 联系人名称
Mjob nvarchar(60) not null, --联系人职务
Msite nvarchar(120) not null, --公司地址
Mcity nvarchar(30) not null, --供应商所在城市
Marea nvarchar(30) not null, --供应商所在地区
Mcode nvarchar(20) not null, --供应商所在地区邮政编码
Mcnty  nvarchar(30) unique ,-- 国家
Mnumb  nvarchar(48) unique ,-- 电话
Mfax   nvarchar(48) unique ,-- 传真
Mweb ntext not null, --供应商主页
)

create table Product
(
Pno int primary key,--产品id
Pname nvarchar(80) unique,--产品名称
Qunit nvarchar(40) not null,--单位数量
Price money not null,--单价
Qinve smallint check(Qinve >= 0),--库存量(>=0)
Qorde smallint check(Qorde >= 0),--订购量(>=0)
Qreor smallint check(Qreor >= 0),--再订购量(>=0)
Dcont bit check (Dcont = 0 or Dcont = 1)default 1,--中止 (0代表正常,1代表暂停)
);

create table Orders
(
Ono int primary key,--订单ID
Oorder datetime not null,--订购日期
Osend datetime ,--发货日期(触发器)
Oarrive datetime ,--到货日期(触发器)
Oconfirm datetime not null,--货款确认日期
Ofreight money check(Ofreight>=0),--运费	
Oname nvarchar(80) not null,--货主名称
Osite nvarchar(120) not null,--货主地址
Ocity nvarchar(30) not null,--货主城市
Oarea nvarchar(30) not null,--货主地区
Ocode nvarchar(20) not null,--货主邮政编码
Ocnty nvarchar(30) not null,--货主国家
);

create table OrderList
(
Ono int, --订单id
Pno int, --产品id
Pnum smallint, --数量
foreign key (Pno) references Product(Pno),
foreign key (Ono) references Orders(Ono),
);

use assignment_3;

create table Service
(
Cno nvarchar(10),--客户id
Sno int,--运货商id 
foreign key (Cno) references Clients(Cno),
foreign key (Sno) references Shippers(Sno),
);

create table Purchase
(
Ono int,--订单id
Cno nvarchar(10),--客户id
foreign key(Ono) references Orders(Ono),
foreign key (Cno) references Clients(Cno),
);

create table Transport
(
Ono int,--订单id
Sno int,--运货商id
foreign key(Ono) references Orders(Ono),
foreign key(Sno) references Shippers(Sno),
);

create table Supply
(
Mno int ,--供应商id
Pno int ,--产品id
foreign key(Mno) references Manufacturer(Mno),
foreign key(Pno) references Product(Pno),
)

create table Belong
(
Kno int ,--类别ID
Pno int ,--产品id
foreign key(Kno) references Kinds(Kno),
foreign key(Pno) references Product(Pno),
)


