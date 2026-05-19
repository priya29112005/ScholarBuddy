-- Drop old tables if they exist
DROP TABLE IF EXISTS college_queries;
DROP TABLE IF EXISTS additional_fees;
DROP TABLE IF EXISTS courses;

-- ============================================================
-- COURSES table (unchanged)
-- ============================================================
CREATE TABLE courses (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT UNIQUE NOT NULL,
    description TEXT
);

-- ============================================================
-- ADDITIONAL FEES table (unchanged)
-- ============================================================
CREATE TABLE additional_fees (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    fee_type TEXT,
    amount TEXT
);

-- ============================================================
-- COLLEGE_QUERIES table – now with language support
-- ============================================================
CREATE TABLE college_queries (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    question TEXT NOT NULL,          -- question in the specified language
    answer TEXT NOT NULL,            -- answer in the same language
    language TEXT NOT NULL,          -- language code: en, hi, kn, ta, te, ml
    course_id INTEGER,
    FOREIGN KEY(course_id) REFERENCES courses(id),
    UNIQUE(question, language)       -- same question in different languages is allowed
);

-- ============================================================
-- COURSES DATA
-- ============================================================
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

-- ============================================================
-- ADDITIONAL FEES DATA
-- ============================================================
INSERT INTO additional_fees (fee_type, amount) VALUES
('Library Fee', '2000'),
('Lab Fee', '3000'),
('Sports Fee', '1500'),
('Exam Fee', '2500'),
('Hostel Fee', '50000'),
('Uniform Fee (First Year Only)', '6000'),
('Non-Karnataka Students Additional Fee', '10000');

-- ============================================================
-- FUNCTION to get course_id by name (used in INSERTs)
-- ============================================================
-- (We'll use subqueries directly as before)

-- ============================================================
-- 1. BCA FEE STRUCTURE (6 languages)
-- ============================================================
INSERT INTO college_queries (question, answer, language, course_id) VALUES
-- English
('What is the fee structure for BCA?',
 'The semester-wise fee for BCA is ₹50,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.',
 'en', (SELECT id FROM courses WHERE name='BCA')),
-- Hindi
('BCA के लिए फीस संरचना क्या है?',
 'बीसीए के लिए सेमेस्टर-वार शुल्क ₹50,000 प्रति सेमेस्टर है। अतिरिक्त शुल्क: पुस्तकालय ₹2,000, प्रयोगशाला ₹3,000, परीक्षा ₹2,500।',
 'hi', (SELECT id FROM courses WHERE name='BCA')),
-- Kannada
('BCA ಗೆ ಶುಲ್ಕ ರಚನೆ ಏನು?',
 'ಬಿಸಿಎಗೆ ಸೆಮೆಸ್ಟರ್ ವಾರದ ಶುಲ್ಕ ಪ್ರತಿ ಸೆಮೆಸ್ಟರ್ಗೆ ₹50,000. ಹೆಚ್ಚುವರಿ ಶುಲ್ಕಗಳು: ಗ್ರಂಥಾಲಯ ₹2,000, ಪ್ರಯೋಗಾಲಯ ₹3,000, ಪರೀಕ್ಷೆ ₹2,500.',
 'kn', (SELECT id FROM courses WHERE name='BCA')),
-- Tamil
('பி.சி.ஏ.க்கான கட்டண அமைப்பு என்ன?',
 'பி.சி.ஏ.க்கான செமஸ்டர் கட்டணம் ஒரு செமஸ்டருக்கு ₹50,000 ஆகும். கூடுதல் கட்டணங்கள்: நூலகம் ₹2,000, ஆய்வகம் ₹3,000, தேர்வு ₹2,500.',
 'ta', (SELECT id FROM courses WHERE name='BCA')),
-- Telugu
('BCA కి ఫీజు నిర్మాణం ఏమిటి?',
 'BCA కి సెమిస్టర్ వారీ ఫీజు ₹50,000 ప్రతి సెమిస్టర్. అదనపు రుసుములు: లైబ్రరీ ₹2,000, ల్యాబ్ ₹3,000, పరీక్ష ₹2,500.',
 'te', (SELECT id FROM courses WHERE name='BCA')),
-- Malayalam
('ബി.സി.എ.യുടെ ഫീസ് ഘടന എന്താണ്?',
 'ബി.സി.എ.യുടെ സെമസ്റ്റർ ഫീസ് ഒരു സെമസ്റ്ററിന് ₹50,000 ആണ്. അധിക ഫീസ്: ലൈബ്രറി ₹2,000, ലാബ് ₹3,000, പരീക്ഷ ₹2,500.',
 'ml', (SELECT id FROM courses WHERE name='BCA'));

-- ============================================================
-- 2. BBA FEE STRUCTURE (6 languages)
-- ============================================================
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What is the fee structure for BBA?',
 'The semester-wise fee for BBA is ₹45,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.',
 'en', (SELECT id FROM courses WHERE name='BBA')),
('BBA के लिए फीस संरचना क्या है?',
 'बीबीए के लिए सेमेस्टर-वार शुल्क ₹45,000 प्रति सेमेस्टर है। अतिरिक्त शुल्क: पुस्तकालय ₹2,000, प्रयोगशाला ₹3,000, परीक्षा ₹2,500।',
 'hi', (SELECT id FROM courses WHERE name='BBA')),
('BBA ಗೆ ಶುಲ್ಕ ರಚನೆ ಏನು?',
 'ಬಿಬಿಎಗೆ ಸೆಮೆಸ್ಟರ್ ವಾರದ ಶುಲ್ಕ ಪ್ರತಿ ಸೆಮೆಸ್ಟರ್ಗೆ ₹45,000. ಹೆಚ್ಚುವರಿ ಶುಲ್ಕಗಳು: ಗ್ರಂಥಾಲಯ ₹2,000, ಪ್ರಯೋಗಾಲಯ ₹3,000, ಪರೀಕ್ಷೆ ₹2,500.',
 'kn', (SELECT id FROM courses WHERE name='BBA')),
('பி.பி.ஏ.க்கான கட்டண அமைப்பு என்ன?',
 'பி.பி.ஏ.க்கான செமஸ்டர் கட்டணம் ஒரு செமஸ்டருக்கு ₹45,000 ஆகும். கூடுதல் கட்டணங்கள்: நூலகம் ₹2,000, ஆய்வகம் ₹3,000, தேர்வு ₹2,500.',
 'ta', (SELECT id FROM courses WHERE name='BBA')),
('BBA కి ఫీజు నిర్మాణం ఏమిటి?',
 'BBA కి సెమిస్టర్ వారీ ఫీజు ₹45,000 ప్రతి సెమిస్టర్. అదనపు రుసుములు: లైబ్రరీ ₹2,000, ల్యాబ్ ₹3,000, పరీక్ష ₹2,500.',
 'te', (SELECT id FROM courses WHERE name='BBA')),
('ബി.ബി.എ.യുടെ ഫീസ് ഘടന എന്താണ്?',
 'ബി.ബി.എ.യുടെ സെമസ്റ്റർ ഫീസ് ഒരു സെമസ്റ്ററിന് ₹45,000 ആണ്. അധിക ഫീസ്: ലൈബ്രറി ₹2,000, ലാബ് ₹3,000, പരീക്ഷ ₹2,500.',
 'ml', (SELECT id FROM courses WHERE name='BBA'));

-- ============================================================
-- 3. BCom FEE STRUCTURE (6 languages)
-- ============================================================
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What is the fee structure for BCom?',
 'The semester-wise fee for B.Com is ₹40,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.',
 'en', (SELECT id FROM courses WHERE name='BCom')),
('B.Com के लिए फीस संरचना क्या है?',
 'बी.कॉम के लिए सेमेस्टर-वार शुल्क ₹40,000 प्रति सेमेस्टर है। अतिरिक्त शुल्क: पुस्तकालय ₹2,000, प्रयोगशाला ₹3,000, परीक्षा ₹2,500।',
 'hi', (SELECT id FROM courses WHERE name='BCom')),
('B.Com ಗೆ ಶುಲ್ಕ ರಚನೆ ಏನು?',
 'ಬಿ.ಕಾಂಗೆ ಸೆಮೆಸ್ಟರ್ ವಾರದ ಶುಲ್ಕ ಪ್ರತಿ ಸೆಮೆಸ್ಟರ್ಗೆ ₹40,000. ಹೆಚ್ಚುವರಿ ಶುಲ್ಕಗಳು: ಗ್ರಂಥಾಲಯ ₹2,000, ಪ್ರಯೋಗಾಲಯ ₹3,000, ಪರೀಕ್ಷೆ ₹2,500.',
 'kn', (SELECT id FROM courses WHERE name='BCom')),
('பி.காம்.க்கான கட்டண அமைப்பு என்ன?',
 'பி.காம்.க்கான செமஸ்டர் கட்டணம் ஒரு செமஸ்டருக்கு ₹40,000 ஆகும். கூடுதல் கட்டணங்கள்: நூலகம் ₹2,000, ஆய்வகம் ₹3,000, தேர்வு ₹2,500.',
 'ta', (SELECT id FROM courses WHERE name='BCom')),
('B.Com కి ఫీజు నిర్మాణం ఏమిటి?',
 'B.Com కి సెమిస్టర్ వారీ ఫీజు ₹40,000 ప్రతి సెమిస్టర్. అదనపు రుసుములు: లైబ్రరీ ₹2,000, ల్యాబ్ ₹3,000, పరీక్ష ₹2,500.',
 'te', (SELECT id FROM courses WHERE name='BCom')),
('ബി.കോം. ഫീസ് ഘടന എന്താണ്?',
 'ബി.കോം. ഫീസ് ഒരു സെമസ്റ്ററിന് ₹40,000 ആണ്. അധിക ഫീസ്: ലൈബ്രറി ₹2,000, ലാബ് ₹3,000, പരീക്ഷ ₹2,500.',
 'ml', (SELECT id FROM courses WHERE name='BCom'));

-- ============================================================
-- 4. BA FEE STRUCTURE (6 languages)
-- ============================================================
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What is the fee structure for BA?',
 'The semester-wise fee for BA is ₹25,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.',
 'en', (SELECT id FROM courses WHERE name='BA')),
('BA के लिए फीस संरचना क्या है?',
 'बीए के लिए सेमेस्टर-वार शुल्क ₹25,000 प्रति सेमेस्टर है। अतिरिक्त शुल्क: पुस्तकालय ₹2,000, प्रयोगशाला ₹3,000, परीक्षा ₹2,500।',
 'hi', (SELECT id FROM courses WHERE name='BA')),
('BA ಗೆ ಶುಲ್ಕ ರಚನೆ ಏನು?',
 'ಬಿಎಗೆ ಸೆಮೆಸ್ಟರ್ ವಾರದ ಶುಲ್ಕ ಪ್ರತಿ ಸೆಮೆಸ್ಟರ್ಗೆ ₹25,000. ಹೆಚ್ಚುವರಿ ಶುಲ್ಕಗಳು: ಗ್ರಂಥಾಲಯ ₹2,000, ಪ್ರಯೋಗಾಲಯ ₹3,000, ಪರೀಕ್ಷೆ ₹2,500.',
 'kn', (SELECT id FROM courses WHERE name='BA')),
('பி.ஏ.க்கான கட்டண அமைப்பு என்ன?',
 'பி.ஏ.க்கான செமஸ்டர் கட்டணம் ஒரு செமஸ்டருக்கு ₹25,000 ஆகும். கூடுதல் கட்டணங்கள்: நூலகம் ₹2,000, ஆய்வகம் ₹3,000, தேர்வு ₹2,500.',
 'ta', (SELECT id FROM courses WHERE name='BA')),
('BA కి ఫీజు నిర్మాణం ఏమిటి?',
 'BA కి సెమిస్టర్ వారీ ఫీజు ₹25,000 ప్రతి సెమిస్టర్. అదనపు రుసుములు: లైబ్రరీ ₹2,000, ల్యాబ్ ₹3,000, పరీక్ష ₹2,500.',
 'te', (SELECT id FROM courses WHERE name='BA')),
('ബി.എ. ഫീസ് ഘടന എന്താണ്?',
 'ബി.എ. ഫീസ് ഒരു സെമസ്റ്ററിന് ₹25,000 ആണ്. അധിക ഫീസ്: ലൈബ്രറി ₹2,000, ലാബ് ₹3,000, പരീക്ഷ ₹2,500.',
 'ml', (SELECT id FROM courses WHERE name='BA'));

-- ============================================================
-- 5. BSW FEE STRUCTURE (6 languages)
-- ============================================================
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What is the fee structure for BSW?',
 'The semester-wise fee for BSW is ₹30,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.',
 'en', (SELECT id FROM courses WHERE name='BSW')),
('BSW के लिए फीस संरचना क्या है?',
 'बीएसडब्ल्यू के लिए सेमेस्टर-वार शुल्क ₹30,000 प्रति सेमेस्टर है। अतिरिक्त शुल्क: पुस्तकालय ₹2,000, प्रयोगशाला ₹3,000, परीक्षा ₹2,500।',
 'hi', (SELECT id FROM courses WHERE name='BSW')),
('BSW ಗೆ ಶುಲ್ಕ ರಚನೆ ಏನು?',
 'ಬಿಎಸ್ಡಬ್ಲ್ಯೂಗೆ ಸೆಮೆಸ್ಟರ್ ವಾರದ ಶುಲ್ಕ ಪ್ರತಿ ಸೆಮೆಸ್ಟರ್ಗೆ ₹30,000. ಹೆಚ್ಚುವರಿ ಶುಲ್ಕಗಳು: ಗ್ರಂಥಾಲಯ ₹2,000, ಪ್ರಯೋಗಾಲಯ ₹3,000, ಪರೀಕ್ಷೆ ₹2,500.',
 'kn', (SELECT id FROM courses WHERE name='BSW')),
('பி.எஸ்.டபிள்யூ.க்கான கட்டண அமைப்பு என்ன?',
 'பி.எஸ்.டபிள்யூ.க்கான செமஸ்டர் கட்டணம் ஒரு செமஸ்டருக்கு ₹30,000 ஆகும். கூடுதல் கட்டணங்கள்: நூலகம் ₹2,000, ஆய்வகம் ₹3,000, தேர்வு ₹2,500.',
 'ta', (SELECT id FROM courses WHERE name='BSW')),
('BSW కి ఫీజు నిర్మాణం ఏమిటి?',
 'BSW కి సెమిస్టర్ వారీ ఫీజు ₹30,000 ప్రతి సెమిస్టర్. అదనపు రుసుములు: లైబ్రరీ ₹2,000, ల్యాబ్ ₹3,000, పరీక్ష ₹2,500.',
 'te', (SELECT id FROM courses WHERE name='BSW')),
('ബി.എസ്.ഡബ്ല്യു. ഫീസ് ഘടന എന്താണ്?',
 'ബി.എസ്.ഡബ്ല്യു. ഫീസ് ഒരു സെമസ്റ്ററിന് ₹30,000 ആണ്. അധിക ഫീസ്: ലൈബ്രറി ₹2,000, ലാബ് ₹3,000, പരീക്ഷ ₹2,500.',
 'ml', (SELECT id FROM courses WHERE name='BSW'));

-- ============================================================
-- 6. MCA FEE STRUCTURE (6 languages)
-- ============================================================
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What is the fee structure for MCA?',
 'The semester-wise fee for MCA is ₹60,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.',
 'en', (SELECT id FROM courses WHERE name='MCA')),
('MCA के लिए फीस संरचना क्या है?',
 'एमसीए के लिए सेमेस्टर-वार शुल्क ₹60,000 प्रति सेमेस्टर है। अतिरिक्त शुल्क: पुस्तकालय ₹2,000, प्रयोगशाला ₹3,000, परीक्षा ₹2,500।',
 'hi', (SELECT id FROM courses WHERE name='MCA')),
('MCA ಗೆ ಶುಲ್ಕ ರಚನೆ ಏನು?',
 'ಎಂಸಿಎಗೆ ಸೆಮೆಸ್ಟರ್ ವಾರದ ಶುಲ್ಕ ಪ್ರತಿ ಸೆಮೆಸ್ಟರ್ಗೆ ₹60,000. ಹೆಚ್ಚುವರಿ ಶುಲ್ಕಗಳು: ಗ್ರಂಥಾಲಯ ₹2,000, ಪ್ರಯೋಗಾಲಯ ₹3,000, ಪರೀಕ್ಷೆ ₹2,500.',
 'kn', (SELECT id FROM courses WHERE name='MCA')),
('எம்.சி.ஏ.க்கான கட்டண அமைப்பு என்ன?',
 'எம்.சி.ஏ.க்கான செமஸ்டர் கட்டணம் ஒரு செமஸ்டருக்கு ₹60,000 ஆகும். கூடுதல் கட்டணங்கள்: நூலகம் ₹2,000, ஆய்வகம் ₹3,000, தேர்வு ₹2,500.',
 'ta', (SELECT id FROM courses WHERE name='MCA')),
('MCA కి ఫీజు నిర్మాణం ఏమిటి?',
 'MCA కి సెమిస్టర్ వారీ ఫీజు ₹60,000 ప్రతి సెమిస్టర్. అదనపు రుసుములు: లైబ్రరీ ₹2,000, ల్యాబ్ ₹3,000, పరీక్ష ₹2,500.',
 'te', (SELECT id FROM courses WHERE name='MCA')),
('എം.സി.എ. ഫീസ് ഘടന എന്താണ്?',
 'എം.സി.എ. ഫീസ് ഒരു സെമസ്റ്ററിന് ₹60,000 ആണ്. അധിക ഫീസ്: ലൈബ്രറി ₹2,000, ലാബ് ₹3,000, പരീക്ഷ ₹2,500.',
 'ml', (SELECT id FROM courses WHERE name='MCA'));

-- ============================================================
-- 7. MBA FEE STRUCTURE (6 languages)
-- ============================================================
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What is the fee structure for MBA?',
 'The semester-wise fee for MBA is ₹70,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.',
 'en', (SELECT id FROM courses WHERE name='MBA')),
('MBA के लिए फीस संरचना क्या है?',
 'एमबीए के लिए सेमेस्टर-वार शुल्क ₹70,000 प्रति सेमेस्टर है। अतिरिक्त शुल्क: पुस्तकालय ₹2,000, प्रयोगशाला ₹3,000, परीक्षा ₹2,500।',
 'hi', (SELECT id FROM courses WHERE name='MBA')),
('MBA ಗೆ ಶುಲ್ಕ ರಚನೆ ಏನು?',
 'ಎಂಬಿಎಗೆ ಸೆಮೆಸ್ಟರ್ ವಾರದ ಶುಲ್ಕ ಪ್ರತಿ ಸೆಮೆಸ್ಟರ್ಗೆ ₹70,000. ಹೆಚ್ಚುವರಿ ಶುಲ್ಕಗಳು: ಗ್ರಂಥಾಲಯ ₹2,000, ಪ್ರಯೋಗಾಲಯ ₹3,000, ಪರೀಕ್ಷೆ ₹2,500.',
 'kn', (SELECT id FROM courses WHERE name='MBA')),
('எம்.பி.ஏ.க்கான கட்டண அமைப்பு என்ன?',
 'எம்.பி.ஏ.க்கான செமஸ்டர் கட்டணம் ஒரு செமஸ்டருக்கு ₹70,000 ஆகும். கூடுதல் கட்டணங்கள்: நூலகம் ₹2,000, ஆய்வகம் ₹3,000, தேர்வு ₹2,500.',
 'ta', (SELECT id FROM courses WHERE name='MBA')),
('MBA కి ఫీజు నిర్మాణం ఏమిటి?',
 'MBA కి సెమిస్టర్ వారీ ఫీజు ₹70,000 ప్రతి సెమిస్టర్. అదనపు రుసుములు: లైబ్రరీ ₹2,000, ల్యాబ్ ₹3,000, పరీక్ష ₹2,500.',
 'te', (SELECT id FROM courses WHERE name='MBA')),
('എം.ബി.എ. ഫീസ് ഘടന എന്താണ്?',
 'എം.ബി.എ. ഫീസ് ഒരു സെമസ്റ്ററിന് ₹70,000 ആണ്. അധിക ഫീസ്: ലൈബ്രറി ₹2,000, ലാബ് ₹3,000, പരീക്ഷ ₹2,500.',
 'ml', (SELECT id FROM courses WHERE name='MBA'));

-- ============================================================
-- 8. MA FEE STRUCTURE (6 languages)
-- ============================================================
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What is the fee structure for MA?',
 'The semester-wise fee for MA is ₹25,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.',
 'en', (SELECT id FROM courses WHERE name='MA')),
('MA के लिए फीस संरचना क्या है?',
 'एमए के लिए सेमेस्टर-वार शुल्क ₹25,000 प्रति सेमेस्टर है। अतिरिक्त शुल्क: पुस्तकालय ₹2,000, प्रयोगशाला ₹3,000, परीक्षा ₹2,500।',
 'hi', (SELECT id FROM courses WHERE name='MA')),
('MA ಗೆ ಶುಲ್ಕ ರಚನೆ ಏನು?',
 'ಎಂಎಗೆ ಸೆಮೆಸ್ಟರ್ ವಾರದ ಶುಲ್ಕ ಪ್ರತಿ ಸೆಮೆಸ್ಟರ್ಗೆ ₹25,000. ಹೆಚ್ಚುವರಿ ಶುಲ್ಕಗಳು: ಗ್ರಂಥಾಲಯ ₹2,000, ಪ್ರಯೋಗಾಲಯ ₹3,000, ಪರೀಕ್ಷೆ ₹2,500.',
 'kn', (SELECT id FROM courses WHERE name='MA')),
('எம்.ஏ.க்கான கட்டண அமைப்பு என்ன?',
 'எம்.ஏ.க்கான செமஸ்டர் கட்டணம் ஒரு செமஸ்டருக்கு ₹25,000 ஆகும். கூடுதல் கட்டணங்கள்: நூலகம் ₹2,000, ஆய்வகம் ₹3,000, தேர்வு ₹2,500.',
 'ta', (SELECT id FROM courses WHERE name='MA')),
('MA కి ఫీజు నిర్మాణం ఏమిటి?',
 'MA కి సెమిస్టర్ వారీ ఫీజు ₹25,000 ప్రతి సెమిస్టర్. అదనపు రుసుములు: లైబ్రరీ ₹2,000, ల్యాబ్ ₹3,000, పరీక్ష ₹2,500.',
 'te', (SELECT id FROM courses WHERE name='MA')),
('എം.എ. ഫീസ് ഘടന എന്താണ്?',
 'എം.എ. ഫീസ് ഒരു സെമസ്റ്ററിന് ₹25,000 ആണ്. അധിക ഫീസ്: ലൈബ്രറി ₹2,000, ലാബ് ₹3,000, പരീക്ഷ ₹2,500.',
 'ml', (SELECT id FROM courses WHERE name='MA'));

-- ============================================================
-- 9. MSW FEE STRUCTURE (6 languages)
-- ============================================================
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What is the fee structure for MSW?',
 'The semester-wise fee for MSW is ₹30,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.',
 'en', (SELECT id FROM courses WHERE name='MSW')),
('MSW के लिए फीस संरचना क्या है?',
 'एमएसडब्ल्यू के लिए सेमेस्टर-वार शुल्क ₹30,000 प्रति सेमेस्टर है। अतिरिक्त शुल्क: पुस्तकालय ₹2,000, प्रयोगशाला ₹3,000, परीक्षा ₹2,500।',
 'hi', (SELECT id FROM courses WHERE name='MSW')),
('MSW ಗೆ ಶುಲ್ಕ ರಚನೆ ಏನು?',
 'ಎಂಎಸ್ಡಬ್ಲ್ಯೂಗೆ ಸೆಮೆಸ್ಟರ್ ವಾರದ ಶುಲ್ಕ ಪ್ರತಿ ಸೆಮೆಸ್ಟರ್ಗೆ ₹30,000. ಹೆಚ್ಚುವರಿ ಶುಲ್ಕಗಳು: ಗ್ರಂಥಾಲಯ ₹2,000, ಪ್ರಯೋಗಾಲಯ ₹3,000, ಪರೀಕ್ಷೆ ₹2,500.',
 'kn', (SELECT id FROM courses WHERE name='MSW')),
('எம்.எஸ்.டபிள்யூ.க்கான கட்டண அமைப்பு என்ன?',
 'எம்.எஸ்.டபிள்யூ.க்கான செமஸ்டர் கட்டணம் ஒரு செமஸ்டருக்கு ₹30,000 ஆகும். கூடுதல் கட்டணங்கள்: நூலகம் ₹2,000, ஆய்வகம் ₹3,000, தேர்வு ₹2,500.',
 'ta', (SELECT id FROM courses WHERE name='MSW')),
('MSW కి ఫీజు నిర్మాణం ఏమిటి?',
 'MSW కి సెమిస్టర్ వారీ ఫీజు ₹30,000 ప్రతి సెమిస్టర్. అదనపు రుసుములు: లైబ్రరీ ₹2,000, ల్యాబ్ ₹3,000, పరీక్ష ₹2,500.',
 'te', (SELECT id FROM courses WHERE name='MSW')),
('എം.എസ്.ഡബ്ല്യു. ഫീസ് ഘടന എന്താണ്?',
 'എം.എസ്.ഡബ്ല്യു. ഫീസ് ഒരു സെമസ്റ്ററിന് ₹30,000 ആണ്. അധിക ഫീസ്: ലൈബ്രറി ₹2,000, ലാബ് ₹3,000, പരീക്ഷ ₹2,500.',
 'ml', (SELECT id FROM courses WHERE name='MSW'));

-- ============================================================
-- 10. MCom FEE STRUCTURE (6 languages)
-- ============================================================
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What is the fee structure for MCom?',
 'The semester-wise fee for M.Com is ₹30,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.',
 'en', (SELECT id FROM courses WHERE name='MCom')),
('M.Com के लिए फीस संरचना क्या है?',
 'एम.कॉम के लिए सेमेस्टर-वार शुल्क ₹30,000 प्रति सेमेस्टर है। अतिरिक्त शुल्क: पुस्तकालय ₹2,000, प्रयोगशाला ₹3,000, परीक्षा ₹2,500।',
 'hi', (SELECT id FROM courses WHERE name='MCom')),
('M.Com ಗೆ ಶುಲ್ಕ ರಚನೆ ಏನು?',
 'ಎಂ.ಕಾಮಿಗೆ ಸೆಮೆಸ್ಟರ್ ವಾರದ ಶುಲ್ಕ ಪ್ರತಿ ಸೆಮೆಸ್ಟರ್ಗೆ ₹30,000. ಹೆಚ್ಚುವರಿ ಶುಲ್ಕಗಳು: ಗ್ರಂಥಾಲಯ ₹2,000, ಪ್ರಯೋಗಾಲಯ ₹3,000, ಪರೀಕ್ಷೆ ₹2,500.',
 'kn', (SELECT id FROM courses WHERE name='MCom')),
('எம்.காம்.க்கான கட்டண அமைப்பு என்ன?',
 'எம்.காம்.க்கான செமஸ்டர் கட்டணம் ஒரு செமஸ்டருக்கு ₹30,000 ஆகும். கூடுதல் கட்டணங்கள்: நூலகம் ₹2,000, ஆய்வகம் ₹3,000, தேர்வு ₹2,500.',
 'ta', (SELECT id FROM courses WHERE name='MCom')),
('M.Com కి ఫీజు నిర్మాణం ఏమిటి?',
 'M.Com కి సెమిస్టర్ వారీ ఫీజు ₹30,000 ప్రతి సెమిస్టర్. అదనపు రుసుములు: లైబ్రరీ ₹2,000, ల్యాబ్ ₹3,000, పరీక్ష ₹2,500.',
 'te', (SELECT id FROM courses WHERE name='MCom')),
('എം.കോം. ഫീസ് ഘടന എന്താണ്?',
 'എം.കോം. ഫീസ് ഒരു സെമസ്റ്ററിന് ₹30,000 ആണ്. അധിക ഫീസ്: ലൈബ്രറി ₹2,000, ലാബ് ₹3,000, പരീക്ഷ ₹2,500.',
 'ml', (SELECT id FROM courses WHERE name='MCom'));

-- ============================================================
-- GENERAL QUERIES (course_id = NULL) – 6 languages each
-- ============================================================

-- 11. What are the additional fees?
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What are the additional fees?',
 'Library Fee: ₹2,000, Lab Fee: ₹3,000, Sports Fee: ₹1,500, Exam Fee: ₹2,500, Hostel Fee: ₹50,000, Uniform Fee (First Year Only): ₹6,000, Non-Karnataka Students Additional Fee: ₹10,000, Exam Registration Fee: As notified by the university.',
 'en', NULL),
('अतिरिक्त शुल्क क्या हैं?',
 'पुस्तकालय शुल्क: ₹2,000, प्रयोगशाला शुल्क: ₹3,000, खेल शुल्क: ₹1,500, परीक्षा शुल्क: ₹2,500, छात्रावास शुल्क: ₹50,000, वर्दी शुल्क (केवल प्रथम वर्ष): ₹6,000, गैर-कर्नाटक छात्र अतिरिक्त शुल्क: ₹10,000। परीक्षा पंजीकरण शुल्क विश्वविद्यालय द्वारा अधिसूचित किया जाता है।',
 'hi', NULL),
('ಹೆಚ್ಚುವರಿ ಶುಲ್ಕಗಳು ಯಾವುವು?',
 'ಗ್ರಂಥಾಲಯ ಶುಲ್ಕ: ₹2,000, ಪ್ರಯೋಗಾಲಯ ಶುಲ್ಕ: ₹3,000, ಕ್ರೀಡಾ ಶುಲ್ಕ: ₹1,500, ಪರೀಕ್ಷಾ ಶುಲ್ಕ: ₹2,500, ವಸತಿ ನಿಲಯ ಶುಲ್ಕ: ₹50,000, ಸಮವಸ್ತ್ರ ಶುಲ್ಕ (ಮೊದಲ ವರ್ಷ ಮಾತ್ರ): ₹6,000, ಕರ್ನಾಟಕೇತರ ವಿದ್ಯಾರ್ಥಿಗಳ ಹೆಚ್ಚುವರಿ ಶುಲ್ಕ: ₹10,000. ಪರೀಕ್ಷಾ ನೋಂದಣಿ ಶುಲ್ಕವು ವಿಶ್ವವಿದ್ಯಾಲಯವು ಪ್ರಕಟಿಸಿದಂತೆ ಇರುತ್ತದೆ.',
 'kn', NULL),
('கூடுதல் கட்டணங்கள் என்ன?',
 'நூலகக் கட்டணம்: ₹2,000, ஆய்வகக் கட்டணம்: ₹3,000, விளையாட்டுக் கட்டணம்: ₹1,500, தேர்வுக் கட்டணம்: ₹2,500, விடுதிக் கட்டணம்: ₹50,000, சீருடைக் கட்டணம் (முதல் ஆண்டு மட்டும்): ₹6,000, கர்நாடகா அல்லாத மாணவர்களுக்கான கூடுதல் கட்டணம்: ₹10,000. தேர்வுப் பதிவுக் கட்டணம் பல்கலைக்கழகத்தால் அறிவிக்கப்படும்.',
 'ta', NULL),
('అదనపు రుసుములు ఏమిటి?',
 'లైబ్రరీ రుసుము: ₹2,000, ల్యాబ్ రుసుము: ₹3,000, క్రీడల రుసుము: ₹1,500, పరీక్ష రుసుము: ₹2,500, హాస్టల్ రుసుము: ₹50,000, యూనిఫాం రుసుము (మొదటి సంవత్సరం మాత్రమే): ₹6,000, కర్ణాటకేతర విద్యార్థులకు అదనపు రుసుము: ₹10,000. పరీక్ష నమోదు రుసుము విశ్వవిద్యాలయం నోటిఫై చేసినట్లు ఉంటుంది.',
 'te', NULL),
('അധിക ഫീസ് എന്തൊക്കെയാണ്?',
 'ലൈബ്രറി ഫീസ്: ₹2,000, ലാബ് ഫീസ്: ₹3,000, സ്പോർട്സ് ഫീസ്: ₹1,500, പരീക്ഷാ ഫീസ്: ₹2,500, ഹോസ്റ്റൽ ഫീസ്: ₹50,000, യൂണിഫോം ഫീസ് (ഒന്നാം വർഷം മാത്രം): ₹6,000, കർണാടക ഇതര വിദ്യാർത്ഥികൾക്കുള്ള അധിക ഫീസ്: ₹10,000. പരീക്ഷാ രജിസ്ട്രേഷൻ ഫീസ് സർവ്വകലാശാല അറിയിക്കുന്നത് പോലെയായിരിക്കും.',
 'ml', NULL);

-- 12. How much is the exam registration fee?
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('How much is the exam registration fee?',
 'The exam registration fee is as notified by the university each semester.',
 'en', NULL),
('परीक्षा पंजीकरण शुल्क कितना है?',
 'परीक्षा पंजीकरण शुल्क प्रत्येक सेमेस्टर में विश्वविद्यालय द्वारा अधिसूचित किया जाता है।',
 'hi', NULL),
('ಪರೀಕ್ಷಾ ನೋಂದಣಿ ಶುಲ್ಕ ಎಷ್ಟು?',
 'ಪರೀಕ್ಷಾ ನೋಂದಣಿ ಶುಲ್ಕವು ಪ್ರತಿ ಸೆಮೆಸ್ಟರ್ನಲ್ಲಿ ವಿಶ್ವವಿದ್ಯಾಲಯವು ಪ್ರಕಟಿಸಿದಂತೆ ಇರುತ್ತದೆ.',
 'kn', NULL),
('தேர்வுப் பதிவுக் கட்டணம் எவ்வளவு?',
 'தேர்வுப் பதிவுக் கட்டணம் ஒவ்வொரு செமஸ்டரிலும் பல்கலைக்கழகத்தால் அறிவிக்கப்படும்.',
 'ta', NULL),
('పరీక్ష నమోదు రుసుము ఎంత?',
 'పరీక్ష నమోదు రుసుము ప్రతి సెమిస్టర్ లో విశ్వవిద్యాలయం నోటిఫై చేసినట్లు ఉంటుంది.',
 'te', NULL),
('പരീക്ഷാ രജിസ്ട്രേഷൻ ഫീസ് എത്രയാണ്?',
 'പരീക്ഷാ രജിസ്ട്രേഷൻ ഫീസ് ഓരോ സെമസ്റ്ററിലും സർവ്വകലാശാല അറിയിക്കുന്നത് പോലെയായിരിക്കും.',
 'ml', NULL);

-- 13. Is hostel facility available?
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('Is hostel facility available?',
 'Yes, hostel facility is available for both boys and girls.',
 'en', NULL),
('क्या छात्रावास की सुविधा उपलब्ध है?',
 'हाँ, लड़कों और लड़कियों दोनों के लिए छात्रावास की सुविधा उपलब्ध है।',
 'hi', NULL),
('ವಸತಿ ನಿಲಯದ ಸೌಲಭ್ಯ ಲಭ್ಯವಿದೆಯೇ?',
 'ಹೌದು, ಹುಡುಗರು ಮತ್ತು ಹುಡುಗಿಯರಿಬ್ಬರಿಗೂ ವಸತಿ ನಿಲಯದ ಸೌಲಭ್ಯವಿದೆ.',
 'kn', NULL),
('விடுதி வசதி உள்ளதா?',
 'ஆம், ஆண்கள் மற்றும் பெண்கள் இருவருக்கும் விடுதி வசதி உள்ளது.',
 'ta', NULL),
('హాస్టల్ సౌకర్యం అందుబాటులో ఉందా?',
 'అవును, అబ్బాయిలు మరియు అమ్మాయిలు ఇద్దరికీ హాస్టల్ సౌకర్యం ఉంది.',
 'te', NULL),
('ഹോസ്റ്റൽ സൗകര്യം ലഭ്യമാണോ?',
 'അതെ, ആൺകുട്ടികൾക്കും പെൺകുട്ടികൾക്കും ഹോസ്റ്റൽ സൗകര്യം ലഭ്യമാണ്.',
 'ml', NULL);

-- 14. What UG programs are offered?
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What UG programs are offered?',
 'BCA, BBA, B.Com, BA, BSW',
 'en', NULL),
('कौन से स्नातक कार्यक्रम पेश किए जाते हैं?',
 'बीसीए, बीबीए, बी.कॉम, बीए, बीएसडब्ल्यू',
 'hi', NULL),
('ಯಾವ ಯುಜಿ ಕಾರ್ಯಕ್ರಮಗಳನ್ನು ನೀಡಲಾಗುತ್ತದೆ?',
 'ಬಿಸಿಎ, ಬಿಬಿಎ, ಬಿ.ಕಾಂ, ಬಿಎ, ಬಿಎಸ್ಡಬ್ಲ್ಯೂ',
 'kn', NULL),
('எந்த யு.ஜி படிப்புகள் வழங்கப்படுகின்றன?',
 'பி.சி.ஏ, பி.பி.ஏ, பி.காம், பி.ஏ, பி.எஸ்.டபிள்யூ',
 'ta', NULL),
('ఏ యు.జి కార్యక్రమాలు అందించబడతాయి?',
 'BCA, BBA, B.Com, BA, BSW',
 'te', NULL),
('ഏത് യു.ജി പ്രോഗ്രാമുകളാണ് വാഗ്ദാനം ചെയ്യുന്നത്?',
 'ബി.സി.എ, ബി.ബി.എ, ബി.കോം, ബി.എ, ബി.എസ്.ഡബ്ല്യു',
 'ml', NULL);

-- 15. What PG programs are offered?
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What PG programs are offered?',
 'MA, MSW, M.Com',
 'en', NULL),
('कौन से स्नातकोत्तर कार्यक्रम पेश किए जाते हैं?',
 'एमए, एमएसडब्ल्यू, एम.कॉम',
 'hi', NULL),
('ಯಾವ ಪಿಜಿ ಕಾರ್ಯಕ್ರಮಗಳನ್ನು ನೀಡಲಾಗುತ್ತದೆ?',
 'ಎಂಎ, ಎಂಎಸ್ಡಬ್ಲ್ಯೂ, ಎಂ.ಕಾಂ',
 'kn', NULL),
('எந்த பி.ஜி படிப்புகள் வழங்கப்படுகின்றன?',
 'எம்.ஏ, எம்.எஸ்.டபிள்யூ, எம்.காம்',
 'ta', NULL),
('ఏ పి.జి కార్యక్రమాలు అందించబడతాయి?',
 'MA, MSW, M.Com',
 'te', NULL),
('ഏത് പി.ജി പ്രോഗ്രാമുകളാണ് വാഗ്ദാനം ചെയ്യുന്നത്?',
 'എം.എ, എം.എസ്.ഡബ്ല്യു, എം.കോം',
 'ml', NULL);

-- 16. Who is the principal?
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('Who is the principal?',
 'The principal of the college is Father Geo.',
 'en', NULL),
('प्रिंसिपल कौन हैं?',
 'कॉलेज के प्रिंसिपल फादर जियो हैं।',
 'hi', NULL),
('ಪ್ರಾಂಶುಪಾಲರು ಯಾರು?',
 'ಕಾಲೇಜಿನ ಪ್ರಾಂಶುಪಾಲರು ಫಾದರ್ ಜಿಯೋ ಆಗಿದ್ದಾರೆ.',
 'kn', NULL),
('முதல்வர் யார்?',
 'கல்லூரியின் முதல்வர் பாதர் ஜியோ ஆவார்.',
 'ta', NULL),
('ప్రిన్సిపాల్ ఎవరు?',
 'కళాశాల ప్రిన్సిపాల్ ఫాదర్ జియో.',
 'te', NULL),
('പ്രിൻസിപ്പൽ ആരാണ്?',
 'കോളേജിന്റെ പ്രിൻസിപ്പൽ ഫാദർ ജിയോ ആണ്.',
 'ml', NULL);

-- 17. What is the college timing?
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What is the college timing?',
 'College operates from 9:00 AM to 3:00 PM.',
 'en', NULL),
('कॉलेज का समय क्या है?',
 'कॉलेज सुबह 9:00 बजे से दोपहर 3:00 बजे तक संचालित होता है।',
 'hi', NULL),
('ಕಾಲೇಜಿನ ಸಮಯ ಯಾವುದು?',
 'ಕಾಲೇಜು ಬೆಳಿಗ್ಗೆ 9:00 ರಿಂದ ಮಧ್ಯಾಹ್ನ 3:00 ರವರೆಗೆ ಕಾರ್ಯನಿರ್ವಹಿಸುತ್ತದೆ.',
 'kn', NULL),
('கல்லூரி நேரம் எது?',
 'கல்லூரி காலை 9:00 மணி முதல் பிற்பகல் 3:00 மணி வரை இயங்குகிறது.',
 'ta', NULL),
('కళాశాల సమయం ఏమిటి?',
 'కళాశాల ఉదయం 9:00 నుండి మధ్యాహ్నం 3:00 వరకు పనిచేస్తుంది.',
 'te', NULL),
('കോളേജ് സമയം എന്താണ്?',
 'കോളേജ് രാവിലെ 9:00 മുതൽ ഉച്ചകഴിഞ്ഞ് 3:00 വരെ പ്രവർത്തിക്കുന്നു.',
 'ml', NULL);

-- 18. Where can I get my ID card?
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('Where can I get my ID card?',
 'You can collect your ID card from the admin office.',
 'en', NULL),
('मैं अपना आईडी कार्ड कहाँ से प्राप्त कर सकता हूँ?',
 'आप अपना आईडी कार्ड प्रशासनिक कार्यालय से प्राप्त कर सकते हैं।',
 'hi', NULL),
('ನನ್ನ ಐಡಿ ಕಾರ್ಡ್ ಅನ್ನು ನಾನು ಎಲ್ಲಿ ಪಡೆಯಬಹುದು?',
 'ನಿಮ್ಮ ಐಡಿ ಕಾರ್ಡ್ ಅನ್ನು ಆಡಳಿತ ಕಚೇರಿಯಿಂದ ಸಂಗ್ರಹಿಸಬಹುದು.',
 'kn', NULL),
('எனது அடையாள அட்டையை நான் எங்கே பெற முடியும்?',
 'உங்கள் அடையாள அட்டையை நிர்வாக அலுவலகத்தில் பெற்றுக்கொள்ளலாம்.',
 'ta', NULL),
('నా ID కార్డు ఎక్కడ పొందగలను?',
 'మీ ID కార్డును అడ్మిన్ ఆఫీస్ నుండి సేకరించుకోవచ్చు.',
 'te', NULL),
('എന്റെ ഐഡി കാർഡ് എവിടെ നിന്ന് ലഭിക്കും?',
 'നിങ്ങളുടെ ഐഡി കാർഡ് അഡ്മിൻ ഓഫീസിൽ നിന്ന് ശേഖരിക്കാം.',
 'ml', NULL);

-- 19. What are the admission requirements?
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What are the admission requirements?',
 'You need to submit your 12th-grade mark sheet and entrance exam score.',
 'en', NULL),
('प्रवेश आवश्यकताएँ क्या हैं?',
 'आपको अपनी 12वीं कक्षा की मार्कशीट और प्रवेश परीक्षा स्कोर जमा करना होगा।',
 'hi', NULL),
('ಪ್ರವೇಶಕ್ಕೆ ಅಗತ್ಯತೆಗಳು ಯಾವುವು?',
 'ನಿಮ್ಮ 12ನೇ ತರಗತಿಯ ಮಾರ್ಕ್ಶೀಟ್ ಮತ್ತು ಪ್ರವೇಶ ಪರೀಕ್ಷೆಯ ಸ್ಕೋರ್ ಸಲ್ಲಿಸಬೇಕಾಗುತ್ತದೆ.',
 'kn', NULL),
('சேர்க்கைக்கான தேவைகள் என்ன?',
 'நீங்கள் உங்கள் 12ஆம் வகுப்பு மதிப்பெண் சீட்டு மற்றும் நுழைவுத் தேர்வு மதிப்பெண்ணை சமர்ப்பிக்க வேண்டும்.',
 'ta', NULL),
('ప్రవేశ అవసరాలు ఏమిటి?',
 'మీరు మీ 12వ తరగతి మార్కుల షీట్ మరియు ప్రవేశ పరీక్ష స్కోరును సమర్పించాలి.',
 'te', NULL),
('പ്രവേശന ആവശ്യകതകൾ എന്തൊക്കെയാണ്?',
 'നിങ്ങളുടെ 12-ാം ക്ലാസ് മാർക്ക്ഷീറ്റും പ്രവേശന പരീക്ഷ സ്കോറും സമർപ്പിക്കേണ്ടതുണ്ട്.',
 'ml', NULL);

-- 20. Where is the college located?
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('Where is the college located?',
 'Don Bosco College is located in K R Puram, Bengaluru.',
 'en', NULL),
('कॉलेज कहाँ स्थित है?',
 'डॉन बॉस्को कॉलेज बेंगलुरु के के आर पुरम में स्थित है।',
 'hi', NULL),
('ಕಾಲೇಜು ಎಲ್ಲಿದೆ?',
 'ಡಾನ್ ಬಾಸ್ಕೊ ಕಾಲೇಜು ಬೆಂಗಳೂರಿನ ಕೆ ಆರ್ ಪುರಂನಲ್ಲಿದೆ.',
 'kn', NULL),
('கல்லூரி எங்கு அமைந்துள்ளது?',
 'டான் பாஸ்கோ கல்லூரி பெங்களூருவில் உள்ள கே ஆர் புரத்தில் அமைந்துள்ளது.',
 'ta', NULL),
('కళాశాల ఎక్కడ ఉంది?',
 'డాన్ బాస్కో కళాశాల బెంగళూరులోని కే ఆర్ పురంలో ఉంది.',
 'te', NULL),
('കോളേജ് എവിടെയാണ് സ്ഥിതി ചെയ്യുന്നത്?',
 'ഡോൺ ബോസ്കോ കോളേജ് ബെംഗളൂരുവിലെ കെ ആർ പുരത്ത് സ്ഥിതി ചെയ്യുന്നു.',
 'ml', NULL);

-- 21. What is the name of the college?
INSERT INTO college_queries (question, answer, language, course_id) VALUES
('What is the name of the college?',
 'The name of the college is Don Bosco College, K R Puram.',
 'en', NULL),
('कॉलेज का नाम क्या है?',
 'कॉलेज का नाम डॉन बॉस्को कॉलेज, के आर पुरम है।',
 'hi', NULL),
('ಕಾಲೇಜಿನ ಹೆಸರೇನು?',
 'ಕಾಲೇಜಿನ ಹೆಸರು ಡಾನ್ ಬಾಸ್ಕೊ ಕಾಲೇಜು, ಕೆ ಆರ್ ಪುರಂ.',
 'kn', NULL),
('கல்லூரியின் பெயர் என்ன?',
 'கல்லூரியின் பெயர் டான் பாஸ்கோ கல்லூரி, கே ஆர் புரம்.',
 'ta', NULL),
('కళాశాల పేరు ఏమిటి?',
 'కళాశాల పేరు డాన్ బాస్కో కళాశాల, కే ఆర్ పురం.',
 'te', NULL),
('കോളേജിന്റെ പേര് എന്താണ്?',
 'കോളേജിന്റെ പേര് ഡോൺ ബോസ്കോ കോളേജ്, കെ ആർ പുരം.',
 'ml', NULL);