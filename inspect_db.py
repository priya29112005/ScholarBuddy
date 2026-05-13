import sqlite3
import os

fn = 'college.db'
print('exists', os.path.exists(fn))
conn = sqlite3.connect(fn)
c = conn.cursor()
print('tables', list(c.execute('SELECT name FROM sqlite_master WHERE type="table"')))
print('schema college_queries', list(c.execute('PRAGMA table_info(college_queries)')))
print('schema courses', list(c.execute('PRAGMA table_info(courses)')))
print('sample college_queries', list(c.execute('SELECT question, answer, course_id FROM college_queries LIMIT 10')))
print('sample courses', list(c.execute('SELECT id, name FROM courses LIMIT 10')))
conn.close()
