CREATE TABLE Members (
    member_id SERIAL PRIMARY KEY,
    m_name VARCHAR(54) NOT NULL,
    m_age INT NOT NULL,
    m_contact VARCHAR(20),
    m_email VARCHAR(100),
    sex VARCHAR(10) CHECK (sex IN ('male', 'm', 'female', 'f'))
);

INSERT INTO Members (m_name, m_age, m_contact, m_email, sex) VALUES
('Raj Kumar', 21, '+9779811111111', 'kumaraj@gmail.com', 'm'),
('Sujan Shrestha', 24, '+9779822222222', 'sujan@gmail.com', 'm'),
('Priya Sharma', 20, '+9779833333333', 'priya@gmail.com', 'f'),
('Nabin Thapa', 27, '+9779844444444', 'nabin@gmail.com', 'm'),
('Anisha Karki', 22, '+9779855555555', 'anisha@gmail.com', 'f'),
('Rohit Gurung', 25, '+9779866666666', 'rohit@gmail.com', 'm');

SELECT * FROM Members