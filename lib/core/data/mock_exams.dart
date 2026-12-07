class ExamRecord {
  final String name, code, description, date, duration, status;
  const ExamRecord(this.name, this.code, this.description, this.date, this.duration, this.status);
}

const mockExams = [
  ExamRecord('Data Structures Midterm', 'CS 201', 'Arrays, Linked Lists & Trees · 50 Questions', 'Dec 08, 2026', '90 min', 'Available'),
  ExamRecord('Object-Oriented Programming', 'CS 202', 'Java Classes & Inheritance · 40 Questions', 'Dec 10, 2026', '75 min', 'Upcoming'),
  ExamRecord('Database Systems Quiz', 'CS 301', 'Relational Databases & SQL · 25 Questions', 'Dec 12, 2026', '45 min', 'Available'),
];
