create table accounts (
    account varchar(50) primary key,
    sector varchar(50) not null,
    year_established int not null,
    revenue decimal (10,2) not null,
    employees int not null,
    office_location varchar(50) not null,
    subsidiary_of varchar(50)
);

create table products (
    product varchar(50) primary key,
    series varchar(3) not null,
    sales_price decimal(10,0) not null
);

create table sales_pipeline (
    opportunity_id int primary key,
    sales_agent varchar(50) not null,
    product varchar(50) not null,
    account varchar(50),
    deal_stage varchar(20) not null,
    engage_date date,
    close_date date,
    close_value decimal(10,0)
);

create table sales_teams (
    sales_agent varchar(50) primary key,
    manager varchar(50) not null,
    regional_office varchar(50) not null
)