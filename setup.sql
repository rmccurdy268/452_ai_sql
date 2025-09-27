CREATE TABLE `Movie`(
    `movie_id` integer PRIMARY KEY,
    `name` VARCHAR(30) NOT NULL,
    `rating` text NOT NULL,
    `premium_showing` BOOLEAN NOT NULL,
    `duration_minutes` INTEGER NOT NULL,
    `screen_type` text NOT NULL
);
CREATE TABLE `TicketTransaction`(
    `transaction_id` INTEGER NOT NULL,
    `ticket_id` INTEGER NOT NULL,
    PRIMARY KEY('transaction_id', `ticket_id`),
    foreign key (`transaction_id`) references `Transaction`(`id`),
    foreign key (`ticket_id`) references `Ticket`(`ticket_id`)
);
CREATE TABLE `ConcessionsTransaction`(
    `transaction_id` INTEGER NOT NULL,
    `concession_id` INTEGER NOT NULL,
    `quantity` INTEGER NOT NULL,
    PRIMARY KEY('transaction_id', `concession_id`),
    foreign key (`transaction_id`) references `Transaction`(`id`),
    foreign key (`concession_id`) references `Concession`(`concession_id`)  
);
CREATE TABLE `Concession`(
    `concession_id` INTEGER PRIMARY KEY,
    `name` TEXT NOT NULL,
    `price` FLOAT(2) NOT NULL
);
CREATE TABLE `Ticket`(
    `ticket_id` INTEGER PRIMARY KEY,
    `price` DECIMAL(8, 2) NOT NULL,
    `showing_id` INTEGER NOT NULL,
    `seat_id` INTEGER NOT NULL,
    foreign key (`showing_id`) references `Showing`(`showing_id`),
    foreign key (`seat_id`) references `Seat`(`seat_id`)
);
CREATE TABLE `Customer`(
    `customer_id` INTEGER PRIMARY KEY,
    `birth_date` DATE,
    `email` TEXT
);
CREATE TABLE `Showing`(
    `showing_id` INTEGER PRIMARY KEY,
    `movie_id` INTEGER NOT NULL,
    `start_time` TIME NOT NULL,
    `end_time` TIME NOT NULL,
    `date` DATE NOT NULL,
    `theater_id` INTEGER NOT NULL,
    foreign key (`movie_id`) references `Movie`(`movie_id`),
    foreign key (`theater_id`) references `Theater`(`theater_id`)
);
CREATE TABLE `Theater`(
    `theater_id` INTEGER PRIMARY KEY,
    `screen_type` text NOT NULL
);
CREATE TABLE `ShowingSeat`(
    `showing_id` INTEGER,
    `seat_id` INTEGER,
    `is_available` BOOLEAN NOT NULL,
    primary key(`showing_id`, `seat_id`),
    foreign key (`showing_id`) references `Showing`(`showing_id`),
    foreign key (`seat_id`) references `Seat`(`seat_id`)
);
CREATE TABLE `Seat`(
    `seat_id` INTEGER PRIMARY KEY,
    `seat_number` integer NOT NULL,
    `seat_row` CHAR NOT NULL,
    `is_available` BOOLEAN NOT NULL,
    `seat_type` text NOT NULL
);
CREATE TABLE `Transactions`(
    `id` INTEGER PRIMARY KEY,
    `customer_id` INTEGER,
    `transaction_datetime` DATETIME NOT NULL,
    `transaction_amount` DECIMAL(8, 2) NOT NULL,
    foreign key (`customer_id`) references `Customer`(`customer_id`)
);