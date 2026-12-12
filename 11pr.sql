--Задание 1

-- Таблица Издательств
CREATE TABLE Publishers (
    publisher_id INT PRIMARY KEY,
    publisher_name VARCHAR(255) NOT NULL,
    publisher_city VARCHAR(100) NOT NULL
);

-- Таблица Книг
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author_name VARCHAR(255) NOT NULL,
    publisher_id INT,
    FOREIGN KEY (publisher_id) REFERENCES Publishers(publisher_id)
);
--Задание 2

-- Таблица Автомобилей (Модель и Производитель)
CREATE TABLE Cars (
    car_model VARCHAR(100) PRIMARY KEY,
    car_manufacturer VARCHAR(100) NOT NULL
);

-- Таблица Результатов гонок
CREATE TABLE RaceResults (
    race_id INT,
    driver_id INT,
    car_model VARCHAR(100),
    finish_time TIME,
    PRIMARY KEY (race_id, driver_id),
    FOREIGN KEY (car_model) REFERENCES Cars(car_model)
);

-- Задание 3 

-- 1. Справочник типов мероприятий и закрепленных за ними комнат
CREATE TABLE EventTypes (
    event_type VARCHAR(50) PRIMARY KEY,
    room_name VARCHAR(100) NOT NULL
);

-- 2. Справочник мероприятий (у каждого мероприятия свой тип)
CREATE TABLE Events (
    event_name VARCHAR(255) PRIMARY KEY,
    event_type VARCHAR(50) NOT NULL,
    FOREIGN KEY (event_type) REFERENCES EventTypes(event_type)
);

-- 3. Таблица Бронирований (факт брони)
CREATE TABLE RoomBookings (
    booking_time DATETIME,
    event_name VARCHAR(255),
    room_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (booking_time, event_name), -- Используем ключ 2
    -- Обеспечиваем уникальность комнаты на конкретное время (Ключ 1)
    UNIQUE (booking_time, room_name),
    FOREIGN KEY (event_name) REFERENCES Events(event_name),
    FOREIGN KEY (room_name) REFERENCES EventTypes(room_name)
);