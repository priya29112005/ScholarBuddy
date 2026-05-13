-- Drop old tables if they exist (for migration/optimization)
DROP TABLE IF EXISTS college_queries;
DROP TABLE IF EXISTS additional_fees;
DROP TABLE IF EXISTS courses;

-- Courses table for course-related issues and mapping
CREATE TABLE courses (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT UNIQUE NOT NULL,
    description TEXT
);

-- Additional fees table (as before)
CREATE TABLE additional_fees (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    fee_type TEXT,
    amount TEXT
);

-- Main queries table, now with course_id for better structure
CREATE TABLE college_queries (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    question TEXT UNIQUE,
    answer TEXT,
    course_id INTEGER,
    FOREIGN KEY(course_id) REFERENCES courses(id)
);

-- Example data for courses
INSERT INTO courses (name, description) VALUES
('BCA', 'Bachelor of Computer Applications'),
('BBA', 'Bachelor of Business Administration'),
('BCom', 'Bachelor of Commerce'),
('BA', 'Bachelor of Arts'),
('BSW', 'Bachelor of Social Work'),
('MCA', 'Master of Computer Applications'),
('MBA', 'Master of Business Administration'),
('MA', 'Master of Arts'),
('MSW', 'Master of Social Work'),
('MCom', 'Master of Commerce');

-- Example course-related queries (linking to courses)
INSERT INTO college_queries (question, answer, course_id) VALUES
('What is the fee structure for BCA?', 'The semester-wise fee for BCA is ₹50,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.', (SELECT id FROM courses WHERE name='BCA')),
('What is the fee structure for BBA?', 'The semester-wise fee for BBA is ₹45,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.', (SELECT id FROM courses WHERE name='BBA')),
('What is the fee structure for BCom?', 'The semester-wise fee for B.Com is ₹40,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.', (SELECT id FROM courses WHERE name='BCom')),
('What is the fee structure for BA?', 'The semester-wise fee for BA is ₹25,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.', (SELECT id FROM courses WHERE name='BA')),
('What is the fee structure for BSW?', 'The semester-wise fee for BSW is ₹30,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.', (SELECT id FROM courses WHERE name='BSW')),
('What is the fee structure for MCA?', 'The semester-wise fee for MCA is ₹60,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.', (SELECT id FROM courses WHERE name='MCA')),
('What is the fee structure for MBA?', 'The semester-wise fee for MBA is ₹70,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.', (SELECT id FROM courses WHERE name='MBA')),
('What is the fee structure for MA?', 'The semester-wise fee for MA is ₹25,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.', (SELECT id FROM courses WHERE name='MA')),
('What is the fee structure for MSW?', 'The semester-wise fee for MSW is ₹30,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.', (SELECT id FROM courses WHERE name='MSW')),
('What is the fee structure for MCom?', 'The semester-wise fee for M.Com is ₹30,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.', (SELECT id FROM courses WHERE name='MCom'));

-- Example additional fees
INSERT INTO additional_fees (fee_type, amount) VALUES
('Library Fee', '2000'),
('Lab Fee', '3000'),
('Sports Fee', '1500'),
('Exam Fee', '2500'),
('Hostel Fee', '50000'),
('Uniform Fee (First Year Only)', '6000'),
('Non-Karnataka Students Additional Fee', '10000');

-- Example general queries (not course-specific)
INSERT INTO college_queries (question, answer, course_id) VALUES
('What are the additional fees?', 'Library Fee: ₹2,000, Lab Fee: ₹3,000, Sports Fee: ₹1,500, Exam Fee: ₹2,500, Hostel Fee: ₹50,000, Uniform Fee (First Year Only): ₹6,000, Non-Karnataka Students Additional Fee: ₹10,000, Exam Registration Fee: As notified by the university.', NULL),
('How much is the exam registration fee?', 'The exam registration fee is as notified by the university each semester.', NULL),
('Is hostel facility available?', 'Yes, hostel facility is available for both boys and girls.', NULL),
('What UG programs are offered?', 'BCA, BBA, B.Com, BA, BSW', NULL),
('What PG programs are offered?', 'MA, MSW, M.Com', NULL),
('Who is the principal?', 'The principal of the college is Father Geo.', NULL),
('What is the college timing?', 'College operates from 9:00 AM to 3:00 PM.', NULL),
('Where can I get my ID card?', 'You can collect your ID card from the admin office.', NULL),
('What are the admission requirements?', 'You need to submit your 12th-grade mark sheet and entrance exam score.', NULL),
('Where is the college located?', 'Don Bosco College is located in K R Puram, Bengaluru.', NULL),
('What is the name of the college?', 'The name of the college is Don Bosco College, K R Puram.', NULL);