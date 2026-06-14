import 'package:flutter/material.dart';

class BookingRecord {
  final String tutorName;
  final String subject;
  final String date;
  final String time;
  final String sessionType;
  final double amount;
  final int monthCount;
  final DateTime timestamp;

  BookingRecord({
    required this.tutorName,
    required this.subject,
    required this.date,
    required this.time,
    required this.sessionType,
    required this.amount,
    required this.monthCount,
    required this.timestamp,
  });
}

// User class extends ChangeNotifier to support real-time UI updates
class User extends ChangeNotifier {
  final String name;
  final String email;
  final String profileImage;
  final String phoneNumber;
  final String joinedDate;
  final List<String> favoriteTutorNames;
  final List<BookingRecord> bookings;

  User({
    required this.name,
    required this.email,
    required this.profileImage,
    this.phoneNumber = 'Not provided',
    this.joinedDate = 'Unknown',
    this.favoriteTutorNames = const [],
    List<BookingRecord>? bookings,
  }) : bookings = bookings ?? [];

  void addBooking(BookingRecord record) {
    bookings.add(record);
    notifyListeners();
  }

  double get totalSpent => bookings.fold(0.0, (sum, item) => sum + item.amount);
}

class Review {
  final String studentName;
  final double rating;
  final String comment;
  Review({required this.studentName, required this.rating, required this.comment});
}

class Tutor {
  final String name;
  final String subject;
  final double rating;
  final double price; // Monthly Fee
  final String imageUrl;
  final String description;
  final bool isOnline;
  final int experienceYears;
  final String biography;
  final String teachingStyle;
  final List<Review> reviews;
  final List<String> qualifications;
  final List<String> subjectsTaught;
  final List<String> availability;
  final int lessonCount;
  final List<String> languages;
  final String education;
  final String lessonFormat;

  Tutor({
    required this.name,
    required this.subject,
    required this.rating,
    required this.price,
    required this.imageUrl,
    required this.description,
    this.isOnline = true,
    required this.experienceYears,
    required this.biography,
    required this.teachingStyle,
    this.reviews = const [],
    required this.qualifications,
    required this.subjectsTaught,
    required this.availability,
    this.lessonCount = 0,
    this.languages = const ['English', 'Malay'],
    required this.education,
    this.lessonFormat = 'Monthly Subscription',
  });
}

final List<Tutor> dummyTutors = [
  Tutor(
    name: 'Cikgu Ahmad Bin Ali',
    subject: 'Bahasa Malaysia',
    rating: 4.9,
    price: 40.0, // RM40/month
    imageUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&h=400&fit=crop',
    description: 'Pakar Karangan SPM & Tatabahasa.',
    experienceYears: 12,
    biography: 'Berpengalaman luas dalam membantu pelajar menguasai teknik penulisan karangan yang cemerlang.',
    teachingStyle: 'Interactive and student-centered focus on exam techniques.',
    reviews: [Review(studentName: 'Siti Nur', rating: 5.0, comment: 'Cikgu sangat membantu dalam karangan!')],
    qualifications: ['Ijazah Sarjana Muda Pendidikan (BM)', 'Guru Cemerlang KPM'],
    subjectsTaught: ['Bahasa Malaysia', 'Komsas'],
    availability: ['Mon - Wed: 8 PM - 10 PM'],
    lessonCount: 150,
    education: 'Bachelor of Education (UM)',
  ),
  Tutor(
    name: 'Ms. Sarah Tan',
    subject: 'English',
    rating: 4.8,
    price: 55.0, // RM55/month
    imageUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400&h=400&fit=crop',
    description: 'Expert in IGCSE English & TESOL.',
    experienceYears: 8,
    biography: 'Helping students to improve their communication skills and writing techniques.',
    teachingStyle: 'Communicative approach with real-life scenarios.',
    reviews: [],
    qualifications: ['MA Applied Linguistics', 'TESOL Certified'],
    subjectsTaught: ['English', 'Literature'],
    availability: ['Daily: 4 PM - 6 PM'],
    lessonCount: 95,
    education: 'MA in Applied Linguistics (UPM)',
  ),
  Tutor(
    name: 'Mr. Lee Wei Kiat',
    subject: 'Mathematics',
    rating: 4.8,
    price: 60.0, // RM60/month
    imageUrl: 'https://images.unsplash.com/photo-1568602471122-7832951cc4c5?w=400&h=400&fit=crop',
    description: 'Expert in Modern Mathematics & Add Mathematics.',
    experienceYears: 15,
    biography: 'PhD in Mathematics. Step-by-step breakdown of problem-solving.',
    teachingStyle: 'Logical deduction and systematic problem-solving methods.',
    reviews: [],
    qualifications: ['BSc Mathematics (UM)', 'PhD Applied Mathematics (UKM)'],
    subjectsTaught: ['Mathematics', 'Additional Mathematics'],
    availability: ['Weekdays: 5 PM - 9 PM'],
    lessonCount: 220,
    education: 'PhD in Applied Mathematics (UKM)',
  ),
  Tutor(
    name: 'Dr. Tan Siew Mei',
    subject: 'Science',
    rating: 4.9,
    price: 50.0, // RM50/month
    imageUrl: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=400&h=400&fit=crop',
    description: 'Specialist in Biology & Chemistry.',
    experienceYears: 10,
    biography: 'Making laboratory science come alive through interactive sessions.',
    teachingStyle: 'Inquiry-based learning with focus on conceptual understanding.',
    reviews: [Review(studentName: 'Emma Watson', rating: 5.0, comment: 'Best science class ever!')],
    qualifications: ['PhD Science (UKM)', 'Science Lab Specialist'],
    subjectsTaught: ['Science'],
    availability: ['Weekends: 10 AM - 4 PM'],
    lessonCount: 180,
    education: 'PhD in Science (UKM)',
  ),
  Tutor(
    name: 'Encik Khairul Azman',
    subject: 'Sejarah',
    rating: 4.7,
    price: 45.0, // RM45/month
    imageUrl: 'https://images.unsplash.com/photo-1542909168-82c3e7fdca5c?w=400&h=400&fit=crop',
    description: 'Pakar Sejarah Malaysia & Asia Tenggara.',
    experienceYears: 9,
    biography: 'Engaging narratives and visual mind-maps for Sejarah mastery.',
    teachingStyle: 'Storytelling combined with timeline visualization.',
    reviews: [],
    qualifications: ['BSc History (USM)', 'Certified History Educator'],
    subjectsTaught: ['Sejarah', 'World History'],
    availability: ['Tue / Thu: 7 PM - 10 PM'],
    lessonCount: 60,
    education: 'BSc History (USM)',
  ),
  Tutor(
    name: 'Madam Geetha Raman',
    subject: 'Geography',
    rating: 4.6,
    price: 45.0, // RM45/month
    imageUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400&h=400&fit=crop',
    description: 'Expert in Human & Physical Geography.',
    experienceYears: 12,
    biography: 'Helping students understand the world.',
    teachingStyle: 'Visual-spatial learning with mapping and case studies.',
    reviews: [],
    qualifications: ['MA Geography (UM)', 'Environmental Consultant'],
    subjectsTaught: ['Geography'],
    availability: ['Daily: 3 PM - 5 PM'],
    lessonCount: 110,
    education: 'MA Geography (UM)',
  ),
];
