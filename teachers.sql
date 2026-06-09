CREATE TABLE teachers (
 id INT GENERATED ALWAYS AS IDENTITY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL,
 ixtisas VARCHAR(100) NOT NULL,
 join_date DATE NOT NULL DEFAULT CURRENT_DATE,

 CONSTRAINT pk_teachers_id PRIMARY KEY (id),
 CONSTRAINT uq_teachers_email UNIQUE (email),
 CONSTRAINT chk_teachers_email_format CHECK (email LIKE '%_@_%._%')
);

INSERT INTO teachers (name, email, ixtisas) VALUES ('AGA', 'aga@gmail.com', 'SQL');
INSERT INTO teachers (name, email, ixtisas) VALUES ('Hesen', 'hesen@gmail.com', 'Python');

SELECT * FROM teachers;