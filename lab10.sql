-- Удаляем таблицы, если они уже существуют
DROP TABLE IF EXISTS Project_Team;
DROP TABLE IF EXISTS Projects;

-- Таблица проектов: храним только информацию о проекте
CREATE TABLE Projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL
);

-- Таблица участников: один участник в одной строке
CREATE TABLE Project_Team (
    project_id INT REFERENCES Projects(project_id),
    employee_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (project_id, employee_name)
);

-- Добавляем проекты
INSERT INTO Projects (project_name)
VALUES
('Website Development'),
('Mobile Application');

-- Добавляем участников проектов
INSERT INTO Project_Team (project_id, employee_name)
VALUES
(1, 'Ivan'),
(1, 'Anna'),
(2, 'Petr'),
(2, 'Maria');

-- Выводим проекты и их участников
SELECT * FROM Projects;
SELECT * FROM Project_Team;


-- Удаляем старые таблицы
DROP TABLE IF EXISTS EquipmentRentals;
DROP TABLE IF EXISTS Equipment;
DROP TABLE IF EXISTS Clients;

-- Таблица клиентов: данные клиента хранятся отдельно
CREATE TABLE Clients (
    client_id INT PRIMARY KEY,
    client_name VARCHAR(100),
    client_email VARCHAR(100)
);

-- Таблица оборудования: информация об оборудовании отдельно
CREATE TABLE Equipment (
    equipment_id INT PRIMARY KEY,
    equipment_name VARCHAR(100)
);

-- Таблица аренды: связывает клиента и оборудование
CREATE TABLE EquipmentRentals (
    client_id INT REFERENCES Clients(client_id),
    equipment_id INT REFERENCES Equipment(equipment_id),
    rental_date DATE,
    PRIMARY KEY (client_id, equipment_id)
);

-- Добавляем клиентов
INSERT INTO Clients VALUES
(1, 'Ivan', 'ivan@mail.com'),
(2, 'Anna', 'anna@mail.com');

-- Добавляем оборудование
INSERT INTO Equipment VALUES
(1, 'Laptop'),
(2, 'Projector');

-- Добавляем записи об аренде
INSERT INTO EquipmentRentals VALUES
(1, 1, '2026-01-10'),
(2, 2, '2026-01-12');

-- Выводим данные
SELECT * FROM Clients;
SELECT * FROM Equipment;
SELECT * FROM EquipmentRentals;


DROP TABLE IF EXISTS StudentGrades;
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;

-- Таблица студентов: информация о студентах отдельно
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100)
);

-- Таблица курсов: информация о преподавателях отдельно
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_professor VARCHAR(100)
);

-- Таблица записей студентов на курсы
CREATE TABLE Enrollments (
    student_id INT REFERENCES Students(student_id),
    course_id INT REFERENCES Courses(course_id),
    PRIMARY KEY (student_id, course_id)
);

-- Таблица оценок: одна оценка за одно задание в отдельной строке
CREATE TABLE StudentGrades (
    student_id INT,
    course_id INT,
    assignment_name VARCHAR(100),
    grade INT,

    PRIMARY KEY (student_id, course_id, assignment_name),

    FOREIGN KEY (student_id, course_id)
        REFERENCES Enrollments(student_id, course_id)
);

-- Добавляем студентов
INSERT INTO Students VALUES
(1, 'Ivan'),
(2, 'Anna');

-- Добавляем курсы и преподавателей
INSERT INTO Courses VALUES
(1, 'Mr. Smith'),
(2, 'Mrs. Brown');

-- Записываем студентов на курсы
INSERT INTO Enrollments VALUES
(1, 1),
(2, 2);

-- Добавляем оценки за отдельные задания
INSERT INTO StudentGrades VALUES
(1, 1, 'Assignment 1', 90),
(1, 1, 'Assignment 2', 85),
(2, 2, 'Assignment 1', 95);

-- Выводим результаты
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
SELECT * FROM StudentGrades;