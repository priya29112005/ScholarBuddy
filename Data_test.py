import sqlite3

def create_and_populate():
    conn = sqlite3.connect("college.db")
    cursor = conn.cursor()

    # Drop tables if they exist
    cursor.execute("DROP TABLE IF EXISTS college_queries")
    cursor.execute("DROP TABLE IF EXISTS additional_fees")
    cursor.execute("DROP TABLE IF EXISTS courses")

    # Create tables
    cursor.execute("""
    CREATE TABLE courses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT UNIQUE NOT NULL,
        description TEXT
    )
    """)
    cursor.execute("""
    CREATE TABLE additional_fees (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        fee_type TEXT,
        amount TEXT
    )
    """)
    cursor.execute("""
    CREATE TABLE college_queries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        question TEXT UNIQUE,
        answer TEXT,
        course_id INTEGER,
        FOREIGN KEY(course_id) REFERENCES courses(id)
    )
    """)

    # Insert courses
    courses = [
        ('BCA', 'Bachelor of Computer Applications'),
        ('BBA', 'Bachelor of Business Administration'),
        ('BCom', 'Bachelor of Commerce'),
        ('BA', 'Bachelor of Arts'),
        ('BSW', 'Bachelor of Social Work'),
        ('MCA', 'Master of Computer Applications'),
        ('MBA', 'Master of Business Administration'),
        ('MA', 'Master of Arts'),
        ('MSW', 'Master of Social Work'),
        ('MCom', 'Master of Commerce')
    ]
    cursor.executemany("INSERT INTO courses (name, description) VALUES (?, ?)", courses)

    # Helper to get course_id by name
    def get_course_id(name):
        cursor.execute("SELECT id FROM courses WHERE name = ?", (name,))
        row = cursor.fetchone()
        return row[0] if row else None

    # Insert course-related queries
    course_queries = [
        ("What is the fee structure for BCA?", "The semester-wise fee for BCA is ₹50,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.", "BCA"),
        ("What is the fee structure for BBA?", "The semester-wise fee for BBA is ₹45,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.", "BBA"),
        ("What is the fee structure for BCom?", "The semester-wise fee for B.Com is ₹40,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.", "BCom"),
        ("What is the fee structure for BA?", "The semester-wise fee for BA is ₹25,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.", "BA"),
        ("What is the fee structure for BSW?", "The semester-wise fee for BSW is ₹30,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.", "BSW"),
        ("What is the fee structure for MCA?", "The semester-wise fee for MCA is ₹60,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.", "MCA"),
        ("What is the fee structure for MBA?", "The semester-wise fee for MBA is ₹70,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.", "MBA"),
        ("What is the fee structure for MA?", "The semester-wise fee for MA is ₹25,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.", "MA"),
        ("What is the fee structure for MSW?", "The semester-wise fee for MSW is ₹30,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.", "MSW"),
        ("What is the fee structure for MCom?", "The semester-wise fee for M.Com is ₹30,000 per semester. Additional fees: Library ₹2,000, Lab ₹3,000, Exam ₹2,500.", "MCom"),
    ]
    for question, answer, course in course_queries:
        course_id = get_course_id(course)
        if course_id is not None:
            cursor.execute(
                "INSERT INTO college_queries (question, answer, course_id) VALUES (?, ?, ?)",
                (question, answer, course_id)
            )

    # Insert additional fees
    additional_fees = [
        ('Library Fee', '2000'),
        ('Lab Fee', '3000'),
        ('Sports Fee', '1500'),
        ('Exam Fee', '2500'),
        ('Hostel Fee', '50000'),
        ('Uniform Fee (First Year Only)', '6000'),
        ('Non-Karnataka Students Additional Fee', '10000')
    ]
    cursor.executemany("INSERT INTO additional_fees (fee_type, amount) VALUES (?, ?)", additional_fees)

    # Insert general queries (not course-specific)
    general_queries = [
        ('What are the additional fees?', 'Library Fee: ₹2,000, Lab Fee: ₹3,000, Sports Fee: ₹1,500, Exam Fee: ₹2,500, Hostel Fee: ₹50,000, Uniform Fee (First Year Only): ₹6,000, Non-Karnataka Students Additional Fee: ₹10,000, Exam Registration Fee: As notified by the university.', None),
        ('How much is the exam registration fee?', 'The exam registration fee is as notified by the university each semester.', None),
        ('Is hostel facility available?', 'Yes, hostel facility is available for both boys and girls.', None),
        ('What UG programs are offered?', 'BCA, BBA, B.Com, BA, BSW', None),
        ('What PG programs are offered?', 'MA, MSW, M.Com', None),
        ('Who is the principal?', 'The principal of the college is Father Geo.', None),
        ('What is the college timing?', 'College operates from 9:00 AM to 3:00 PM.', None),
        ('Where can I get my ID card?', 'You can collect your ID card from the admin office.', None),
        ('What are the admission requirements?', 'You need to submit your 12th-grade mark sheet and entrance exam score.', None),
        ('Where is the college located?', 'Don Bosco College is located in K R Puram, Bengaluru.', None),
        ('What is the name of the college?', 'The name of the college is Don Bosco College, K R Puram.', None)
    ]
    for question, answer, course_id in general_queries:
        cursor.execute(
            "INSERT INTO college_queries (question, answer, course_id) VALUES (?, ?, ?)",
            (question, answer, course_id)
        )

    conn.commit()
    conn.close()

if __name__ == "__main__":
    create_and_populate()