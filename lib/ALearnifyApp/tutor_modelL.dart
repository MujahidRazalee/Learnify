import 'package:flutter/material.dart';

class User {
  final String name;
  final String email;
  final String profileImage;
  final List<String> favoriteTutorNames;

  class Tutor {
  final String teachingStyle;

  Tutor({
  required this.teachingStyle,
  });
  }

  User({
    required this.name,
    required this.email,
    required this.profileImage,
    this.favoriteTutorNames = const [],
  });
}

class Review {
  final String studentName;
  final double rating;
  final String comment;

  Review({
    required this.studentName,
    required this.rating,
    required this.comment,
  });
}

class Tutor {
  final String name;
  final String subject;
  final double rating;
  final double price;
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
    required this.reviews,
    required this.qualifications,
    required this.subjectsTaught,
    required this.availability,
    this.lessonCount = 0,
    this.languages = const ['English', 'Malay'],
    required this.education,
    this.lessonFormat = '1-on-1 Online Session',
  });
}

final List<Tutor> dummyTutors = [
  Tutor(
    name: 'Cikgu Ahmad Bin Ali',
    subject: 'Bahasa Malaysia',
    rating: 4.9,
    price: 45.0,
    imageUrl:
        'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&h=400&fit=crop',
    description: 'Pakar Karangan SPM & Tatabahasa.',
    experienceYears: 12,
    biography:
        'Berpengalaman luas dalam membantu pelajar menguasai teknik penulisan karangan yang cemerlang dengan kosa kata yang menarik.',
    teachingStyle:
        'Fokus kepada penguasaan teknik menjawab soalan peperiksaan and analisis komsas.',
    qualifications: [
      'Ijazah Sarjana Muda Pendidikan (Bahasa Malaysia)',
      'Guru Cemerlang KPM',
    ],
    subjectsTaught: ['Bahasa Malaysia', 'Kesusasteraan Melayu'],
    availability: ['Mon - Wed: 8 PM - 10 PM'],
    lessonCount: 150,
    education: 'Bachelor of Education (UM)',
    languages: ['Malay', 'English'],
    reviews: [
      Review(
        studentName: 'Siti Nur',
        rating: 5.0,
        comment: 'Cikgu sangat membantu dalam karangan!',
      ),
    ],
  ),
  Tutor(
    name: 'Ms. Sarah Tan',
    subject: 'English',
    rating: 4.8,
    price: 55.0,
    imageUrl:
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400&h=400&fit=crop',
    description: 'Expert in IGCSE English & TESOL.',
    experienceYears: 8,
    biography:
        'Help students to improve their communication skills and writing techniques.',
    teachingStyle: 'Interactive learning with various online tools.',
    qualifications: ['MA in Applied Linguistics', 'TESOL Certified'],
    subjectsTaught: ['English', 'Literature'],
    availability: ['Daily: 4 PM - 6 PM'],
    lessonCount: 95,
    education: 'MA in Applied Linguistics (UPM)',
    reviews: [],
  ),
  Tutor(
    name: 'Mr. Lee Wei Kiat',
    subject: 'Mathematics',
    rating: 4.8,
    price: 60.0,
    imageUrl:
        'https://images.unsplash.com/photo-1568602471122-7832951cc4c5?w=400&h=400&fit=crop',
    description: 'Expert in Modern Mathematics & Add Mathematics.',
    experienceYears: 15,
    biography:
        'PhD in Mathematics. I specialize in making complex mathematical equations simple and easy to digest for all students.',
    teachingStyle:
        'Logical deduction and step-by-step breakdown of problem-solving methods.',
    qualifications: ['BSc Mathematics (UM)', 'PhD Applied Mathematics (UKM)'],
    subjectsTaught: ['Mathematics', 'Additional Mathematics'],
    availability: ['Weekdays: 5 PM - 9 PM'],
    lessonCount: 220,
    education: 'PhD in Applied Mathematics (UKM)',
    languages: ['English', 'Mandarin', 'Malay'],
    reviews: [
      Review(
        studentName: 'Adam Tan',
        rating: 5.0,
        comment: 'AddMathematics became my favorite subject!',
      ),
    ],
  ),
  Tutor(
    name: 'Dr. Tan Siew Mei',
    subject: 'Science',
    rating: 4.9,
    price: 65.0,
    imageUrl:
        'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=400&h=400&fit=crop',
    description: 'Specialist in Biology & Chemistry.',
    experienceYears: 10,
    biography:
        'I love making laboratory science come alive through interactive sessions and virtual simulations.',
    teachingStyle:
        'Inquiry-based learning with focus on real-world applications and exam precision.',
    qualifications: ['PhD Science (UKM)', 'Science Lab Specialist'],
    subjectsTaught: ['Science'],
    availability: ['Weekends: 10 AM - 4 PM'],
    lessonCount: 180,
    education: 'PhD in Science (UKM)',
    reviews: [
      Review(
        studentName: 'Emma Watson',
        rating: 5.0,
        comment: 'Best science class ever!',
      ),
    ],
  ),
  Tutor(
    name: 'Encik Khairul Azman',
    subject: 'Sejarah',
    rating: 4.7,
    price: 40.0,
    imageUrl:
        'https://images.unsplash.com/photo-1542909168-82c3e7fdca5c?w=400&h=400&fit=crop',
    description: 'Pakar Sejarah Malaysia & Asia Tenggara.',
    experienceYears: 9,
    biography:
        'Sejarah is a story. I help students connect with the past through engaging narratives and visual mind-maps.',
    teachingStyle:
        'Narrative storytelling method combined with mind-mapping for chronology mastery.',
    qualifications: ['BSc History (USM)', 'Certified History Educator'],
    subjectsTaught: ['Sejarah', 'World History'],
    availability: ['Tue / Thu: 7 PM - 10 PM'],
    lessonCount: 60,
    education: 'BSc History (USM)',
    reviews: [],
  ),
  Tutor(
    name: 'Madam Geetha Raman',
    subject: 'Geography',
    rating: 4.6,
    price: 40.0,
    imageUrl:
        'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400&h=400&fit=crop',
    description: 'Expert in Human & Physical Geography.',
    experienceYears: 12,
    biography:
        'Helping students understand the world and its environmental challenges.',
    teachingStyle: 'Visual maps and case studies analysis.',
    qualifications: ['MA Geography (UM)', 'Environmental Consultant'],
    subjectsTaught: ['Geography'],
    availability: ['Daily: 3 PM - 5 PM'],
    lessonCount: 110,
    education: 'MA Geography (UM)',
    reviews: [
      Review(
        studentName: 'Liam Miller',
        rating: 4.5,
        comment: 'Very well structured lessons.',
      ),
    ],
  ),
];
