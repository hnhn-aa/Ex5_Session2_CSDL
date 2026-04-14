create database session2_csdl;

use session2_csdl;

create table wallets (
	wallet_id int auto_increment,
    customer_id int not null unique,
    balance decimal (15,4) check (balance >=0),
    date_create datetime default (current_timestamp()),
    primary key (wallet_id)
);

create table transitions (
	transition_id int auto_increment,
    wallet_id int not null,
    type_transition enum('deposit','withdraw','payment') not null,
    amount decimal (15,4) not null,
    status_transition enum('pending','success','failed') not null,
    time_transition datetime default (current_timestamp()),
    primary key(transition_id),
    foreign key (wallet_id) references wallets(wallet_id)
);