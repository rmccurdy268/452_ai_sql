INSERT INTO `Movie` (`name`, `rating`, `premium_showing`, `duration_minutes`, `screen_type`)
VALUES
('Mickey 17', 'R', FALSE, 105, 'IMAX'),
('The Marvels', 'PG‑13', TRUE, 115, '3‑D'),
('Saw X', 'R', FALSE, 100, 'STANDARD'),
('Dune: Part Two', 'PG‑13', TRUE, 155, 'IMAX'),
('Wish', 'PG', FALSE, 90, 'STANDARD'),
('Final Destination: Bloodlines', 'R', FALSE, 109, 'STANDARD'),
('Captain America: Brave New World', 'PG‑13', TRUE, 130, 'IMAX'),
('The Conjuring: Last Rites', 'R', FALSE, 115, 'STANDARD'),
('Wicked', 'PG', TRUE, 150, '3‑D'),
('Killers of the Flower Moon', 'R', TRUE, 200, 'IMAX'),
('Minecraft: The Movie', 'PG', TRUE, 100, '3‑D'),
('Warfare', 'R', FALSE, 120, 'STANDARD'),
('The Exorcist: Believer', 'R', FALSE, 110, 'STANDARD'),
('Haunted Mansion', 'PG', FALSE, 110, 'STANDARD'),
('Next Goal Wins', 'PG‑13', FALSE, 115, 'STANDARD'),
('The Flash', 'PG‑13', TRUE, 130, 'IMAX'),
('Elemental', 'PG', FALSE, 100, 'STANDARD'),
('Barbie', 'PG‑13', TRUE, 115, '3‑D'),
('Oppenheimer', 'R', TRUE, 180, '70MM IMAX'),
('Anora', 'R', FALSE, 110, 'STANDARD'),
('Snow White', 'PG', TRUE, 125, '70MM IMAX'),
('The Hunger Games: The Ballad of Songbirds & Snakes', 'PG‑13', TRUE, 140, 'IMAX'),
('The Little Mermaid', 'PG', TRUE, 125, '3‑D');

INSERT INTO `Concession` (`name`, `price`)
VALUES
  ('Popcorn - Large', 6.50),
  ('Soda - Medium', 4.00),
  ('Nachos', 5.75),
  ('Candy - M&Ms', 3.25),
  ('Hot Dog', 4.50);

INSERT INTO `Ticket` (`price`, `showing_id`, `seat_id`)
VALUES
  (12.50, 101, 1),
  (10.00, 102, 2),
  (15.00, 103, 3),
  (9.75, 104, 4),
  (13.25, 105, 5);

INSERT INTO `Customer` (`birth_date`, `email`)
VALUES
  ('1990-05-15', 'alice@example.com'),
  ('1985-11-03', 'bob@example.com'),
  ('2000-08-21', 'carla@example.com'),
  ('1997-02-10', 'derek@example.com'),
  ('1978-12-30', 'elaine@example.com');

INSERT INTO `Showing` (`movie_id`, `start_time`, `end_time`, `date`, `theater_id`)
VALUES
  (1, '14:00:00', '15:45:00', '2023-10-01', 1),
  (2, '16:00:00', '17:49:00', '2023-10-01', 2),
  (3, '18:00:00', '20:10:00', '2023-10-01', 3),
  (4, '20:30:00', '22:25:00', '2023-10-01', 1),
  (5, '13:00:00', '15:30:00', '2023-10-02', 2),
  (2, '13:50:00', '15:39:00', '2023-10-02', 3),
  (5, '15:30:00', '17:40:00', '2023-10-02', 1),
  (3, '16:00:00', '18:10:00', '2023-10-02', 2),
  (1, '17:00:00', '19:30:00', '2023-10-02', 3),
  (4, '18:30:00', '20:25:00', '2023-10-02', 1),
  (1, '19:00:00', '20:45:00', '2023-10-02', 2),
  (2, '20:00:00', '21:49:00', '2023-10-02', 3);

INSERT INTO `Theater` (`screen_type`)
VALUES
  ('IMAX'),
  ('3-D'),
  ('IMAX'),
  ('70MM IMAX');    

INSERT INTO `Seat` (`seat_number`, `seat_row`, `is_available`, `seat_type`)
VALUES
  (1, 'A', TRUE, 'STANDARD'),
  (2, 'A', TRUE, 'STANDARD'),
  (1, 'B', TRUE, 'LUXURY'),
  (2, 'B', FALSE, 'LUXURY'),
  (1, 'C', TRUE, 'D-BOX');

INSERT INTO `TicketTransaction` (`transaction_id`, `ticket_id`)
VALUES
  (1, 1),
  (1, 2),
  (2, 3),
  (3, 4),
  (4, 5);

INSERT INTO `ConcessionsTransaction` (`transaction_id`, `concession_id`, `quantity`)
VALUES
  (1, 1, 2),
  (1, 2, 1),
  (2, 3, 1),
  (3, 4, 3),
  (4, 5, 1);

INSERT INTO `Transactions` (`customer_id`, `transaction_datetime`, `transaction_amount`)
VALUES
  (1, '2023-10-01 14:00:00', 12.50),
  (1, '2023-10-01 14:00:00', 10.00),
  (2, '2023-10-01 16:00:00', 15.00),
  (3, '2023-10-01 18:00:00', 9.75),
  (4, '2023-10-01 20:30:00', 13.25),    
  (NULL, '2023-10-02 13:00:00', 20.00),
  (NULL, '2023-10-02 13:50:00', 25.00), -- Guest transaction
  (5, '2023-10-02 15:30:00', 30.00),
  (2, '2023-10-02 16:00:00', 18.00),
  (3, '2023-10-02 17:00:00', 22.50);