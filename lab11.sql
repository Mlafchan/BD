-- ЗАДАНИЕ 1.
-- 3НФ: выносим информацию об издательстве отдельно,
-- потому что она зависит от publisher_id, а не от book_id.

CREATE TABLE Publishers (
    publisher_id INT PRIMARY KEY,
    publisher_name VARCHAR(100),
    publisher_city VARCHAR(100)
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(200),
    author_name VARCHAR(100),
    publisher_id INT REFERENCES Publishers(publisher_id)
);


-- ЗАДАНИЕ 2.
-- 3НФ: данные о производителе зависят от модели автомобиля,
-- поэтому создаём отдельную таблицу CarModels.

CREATE TABLE CarModels (
    car_model VARCHAR(100) PRIMARY KEY,
    car_manufacturer VARCHAR(100)
);

CREATE TABLE RaceResults (
    race_id INT,
    driver_id INT,
    car_model VARCHAR(100) REFERENCES CarModels(car_model),
    finish_time TIME,
    PRIMARY KEY (race_id, driver_id)
);


-- ЗАДАНИЕ 3.
-- НФБК: тип мероприятия определяет комнату,
-- поэтому выносим эту зависимость в отдельную таблицу.

CREATE TABLE EventTypes (
    event_type VARCHAR(100) PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Events (
    event_name VARCHAR(100) PRIMARY KEY,
    event_type VARCHAR(100) REFERENCES EventTypes(event_type)
);

CREATE TABLE RoomBookings (
    booking_time TIMESTAMP,
    room_name VARCHAR(100),
    event_name VARCHAR(100) REFERENCES Events(event_name),
    PRIMARY KEY (booking_time, room_name),
    UNIQUE (booking_time, event_name)
);