insert into department (short_name, full_name, phone) values
('IVT','Information and Computing Technology','+7-900-100-01-01'),
('PHY','Physics','+7-900-100-01-02'),
('MAT','Mathematics','+7-900-100-01-03'),
('CHM','Chemistry',null);

insert into student (department_id, last_name, first_name, email, birth_date, enrolled_at, is_active) values
(1,'Ivanov','Petr','petr@mail.ru','2003-05-12','2021-09-01',true),
(1,'Petrova','Anna','anna@mail.ru','2004-02-20','2022-09-01',true),
(1,'Sidorov','Oleg','oleg@mail.ru','2002-11-30','2020-09-01',false),
(2,'Smirnov','Ilya','ilya@mail.ru','2003-07-07','2021-09-01',true),
(2,'Kuznetsova','Maria','maria@mail.ru','2004-03-15','2022-09-01',true),
(3,'Popov','Denis','denis@mail.ru','2002-09-09','2020-09-01',true),
(3,'Volkova','Elena','elena@mail.ru','2003-12-12','2021-09-01',true),
(4,'Morozov','Nikita','nikita@mail.ru','2004-01-01','2022-09-01',true),
(4,'Novikova','Olga','olga@mail.ru','2003-06-06','2021-09-01',false),
(1,'Fedorov','Maxim','maxim@mail.ru','2002-08-08','2020-09-01',true),
(2,'Belova','Daria','daria@mail.ru','2004-04-04','2022-09-01',true),
(3,'Orlov','Vlad','vlad@mail.ru','2003-10-10','2021-09-01',true),
(4,'Zaitseva','Sofia','sofia@mail.ru','2002-02-02','2020-09-01',true),
(1,'Kozlov','Artem','artem@mail.ru','2004-05-05','2022-09-01',true),
(2,'Lebedeva','Vera','vera@mail.ru','2003-03-03','2021-09-01',true),
(3,'Sokolov','Egor','egor@mail.ru','2002-07-07','2020-09-01',true),
(1,'Smirnova','Alina','alina@mail.ru','2005-08-15','2023-09-01',true); -- 17-й студент (без зачислений, для запроса 10)

insert into course (code, title, credits) values
('MATH101','Mathematical Analysis',10),
('PHYS101','General Physics',8),
('CS101','Programming',6),
('CS201','Databases',6),
('CHEM101','General Chemistry',8),
('MATH201','Linear Algebra',6),
('PHYS201','Electrodynamics',7),
('CS301','Operating Systems',6),
('MATH301','Probability Theory',5);

insert into enrollment (student_id, course_id, enrolled_at, grade) values
(1,1,'2021-09-05',5),(1,2,'2021-09-05',4),(1,3,'2021-09-05',null),
(2,1,'2022-09-05',4),(2,4,'2022-09-05',5),(3,1,'2020-09-05',3),
(4,2,'2021-09-05',4),(4,3,'2021-09-05',5),(5,4,'2022-09-05',null),
(6,3,'2020-09-05',3),(7,4,'2021-09-05',4),(8,5,'2022-09-05',5),
(9,1,'2021-09-05',2),(10,2,'2020-09-05',3),(11,3,'2022-09-05',4),
(12,4,'2021-09-05',5),(13,5,'2020-09-05',4),(14,1,'2022-09-05',5),
(15,2,'2021-09-05',null),(16,3,'2020-09-05',3);

insert into exam (student_id, course_id, exam_date, grade) values
(1,1,'2025-06-10',5),(1,2,'2025-06-15',4),
(2,1,'2025-06-11',4),(3,1,'2025-06-12',3),
(4,2,'2025-06-13',4),(5,4,'2025-06-14',5),
(6,3,'2025-06-10',3),(7,4,'2025-06-15',4),
(8,5,'2025-06-16',5),(9,1,'2025-06-17',2),
(10,2,'2025-06-18',3),(11,3,'2025-06-19',4),
(12,4,'2025-06-20',5),(13,5,'2025-06-21',4),
(14,1,'2025-06-22',5),(15,2,'2025-06-23',4),
(16,3,'2025-07-01',3),(1,3,'2025-07-02',5),
(2,4,'2025-07-03',4),(4,3,'2025-07-04',5);