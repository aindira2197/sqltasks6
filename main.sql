CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    date_of_birth DATE,
    contact_number VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    specialization VARCHAR(100),
    contact_number VARCHAR(20)
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time TIME,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE prescriptions (
    prescription_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    medication_name VARCHAR(100),
    dosage VARCHAR(50),
    duration VARCHAR(20),
    appointment_id INT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

INSERT INTO patients (patient_id, first_name, last_name, date_of_birth, contact_number, address)
VALUES (1, 'John', 'Doe', '1990-01-01', '1234567890', '123 Main St'),
       (2, 'Jane', 'Doe', '1991-01-01', '9876543210', '456 Elm St'),
       (3, 'Bob', 'Smith', '1980-01-01', '5551234567', '789 Oak St');

INSERT INTO doctors (doctor_id, first_name, last_name, specialization, contact_number)
VALUES (1, 'Mike', 'Johnson', 'Cardiologist', '1112223333'),
       (2, 'Emily', 'Chen', 'Neurologist', '4445556666'),
       (3, 'David', 'Lee', 'Oncologist', '7778889999');

INSERT INTO appointments (appointment_id, patient_id, doctor_id, appointment_date, appointment_time)
VALUES (1, 1, 1, '2022-01-01', '09:00:00'),
       (2, 2, 2, '2022-01-02', '10:00:00'),
       (3, 3, 3, '2022-01-03', '11:00:00');

INSERT INTO prescriptions (prescription_id, patient_id, doctor_id, medication_name, dosage, duration, appointment_id)
VALUES (1, 1, 1, 'Aspirin', '81mg', '7 days', 1),
       (2, 2, 2, 'Ibuprofen', '200mg', '5 days', 2),
       (3, 3, 3, 'Metformin', '500mg', '30 days', 3);

SELECT p.patient_id, p.first_name, p.last_name, d.doctor_id, d.first_name, d.last_name, a.appointment_date, a.appointment_time
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id;

SELECT p.patient_id, p.first_name, p.last_name, pr.prescription_id, pr.medication_name, pr.dosage, pr.duration
FROM patients p
JOIN prescriptions pr ON p.patient_id = pr.patient_id;

SELECT d.doctor_id, d.first_name, d.last_name, COUNT(a.appointment_id) AS appointment_count
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name;

SELECT p.patient_id, p.first_name, p.last_name, COUNT(pr.prescription_id) AS prescription_count
FROM patients p
JOIN prescriptions pr ON p.patient_id = pr.patient_id
GROUP BY p.patient_id, p.first_name, p.last_name;