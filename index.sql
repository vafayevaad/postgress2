CREATE TABLE talabalar (
    student_id SERIAL PRIMARY KEY,
    ism VARCHAR(50),
    shahar VARCHAR(50),
    birth_date DATE,
    baholar INT
);

CREATE TABLE kurslar (
    kurs_id SERIAL PRIMARY KEY,
    kurs_nomi VARCHAR(100),
    baho INT
);

INSERT INTO talabalar (ism, shahar, birth_date, baholar) VALUES
('Shahzod', 'Toshkent', '2004-05-12', 85),
('Sherzod', 'Samarqand', '2003-08-22', 95),
('Malika', 'Toshkent', '2005-01-15', 75),
('Anvar', 'Buxoro', '2004-11-30', 65),
('Dilshod', 'Andijon', '2003-03-10', 88),
('Zilola', 'Toshkent', '2004-07-19', 92);

INSERT INTO kurslar (kurs_nomi, baho) VALUES
('Matematika', 85),
('Matematika', 92),
('Fizika', 78),
('Fizika', 84),
('Tarix', 90);

INSERT INTO talabalar_kurslar (student_id, ism, kurs_nomi) VALUES
(1, 'Shahzod', 'Matematika'),
(2, 'Sherzod', 'Fizika'),
(3, 'Malika', 'Matematika'),
(4, 'Anvar', 'Kimyo');

CREATE INDEX idx_talabalar_student_id ON talabalar(student_id);

SELECT * FROM talabalar ORDER BY baholar DESC;

SELECT * FROM talabalar LIMIT 10 OFFSET 4;

SELECT shahar, COUNT(*) AS oquvchilar_soni FROM talabalar GROUP BY shahar;

SELECT birth_date AS tugilgan_sana FROM talabalar;

SELECT student_id, ism FROM talabalar_kurslar WHERE kurs_nomi = 'Matematika' 

SELECT student_id, ism FROM talabalar_kurslar WHERE kurs_nomi = 'Fizika';

SELECT kurs_nomi, AVG(baho) AS ortacha_baho FROM kurslar GROUP BY kurs_nomi HAVING AVG(baho) > 80;

SELECT * FROM talabalar WHERE (baholar BETWEEN 70 AND 90) OR shahar = 'Toshkent';

SELECT * FROM talabalar WHERE ism ILIKE 'sh%' OR ism ILIKE '%sh';

DROP TABLE IF EXISTS talabalar, kurslar, talabalar_kurslar;



CREATE DATABASE maktab_db;
\c maktab_db

CREATE TABLE talabalar (
    student_id SERIAL PRIMARY KEY,
    ism VARCHAR(50),
    shahar VARCHAR(50),
    yosh INT,
    baholar INT,
    kurs_nomi VARCHAR(100)
);

CREATE TABLE oqituvchilar (
    teacher_id SERIAL PRIMARY KEY,
    ism VARCHAR(50),
    shahar VARCHAR(50)
);

INSERT INTO talabalar (ism, shahar, yosh, baholar, kurs_nomi) VALUES
('Shahzod', 'Samarkand', 20, 85, 'Matematika'),
('Malika', 'Khorezm', 22, 95, 'Matematika'),
('Anvar', 'Toshkent', 26, 75, 'Fizika'),
('Jasur', 'Samarkand', 19, 90, 'Fizika'),
('Zilola', 'Buxoro', 24, 88, 'Kimyo');

INSERT INTO oqituvchilar (ism, shahar) VALUES
('Ravshan', 'Toshkent'),
('Rustam', 'Samarkand'),
('Olimjon', 'Andijon');

CREATE INDEX idx_talabalar_student_id ON talabalar(student_id);
CREATE INDEX idx_oqituvchilar_teacher_id ON oqituvchilar(teacher_id);

SELECT ism, baholar, kurs_nomi 
FROM talabalar 
ORDER BY kurs_nomi, baholar DESC 
LIMIT 10;

SELECT kurs_nomi, AVG(baholar) AS ortacha_baho 
FROM talabalar 
GROUP BY kurs_nomi 
HAVING AVG(baholar) > 85;

SELECT ism, shahar, 'talaba' AS shaxs_turi FROM talabalar;

SELECT ism, shahar, 'o''qituvchi' AS shaxs_turi FROM oqituvchilar;

SELECT * FROM talabalar WHERE (yosh BETWEEN 18 AND 25) OR shahar IN ('Samarkand', 'Khorezm');