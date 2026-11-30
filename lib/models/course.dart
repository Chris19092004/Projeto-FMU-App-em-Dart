import 'package:flutter/material.dart';

class Lesson {
  final String title;
  final String body;
  final String code;

  const Lesson({required this.title, required this.body, required this.code});
}

class Course {
  final String id;
  final String name;
  final String tagline;
  final String codeLanguage;
  final IconData icon;
  final Color color;
  final List<Lesson> lessons;

  const Course({
    required this.id,
    required this.name,
    required this.tagline,
    required this.codeLanguage,
    required this.icon,
    required this.color,
    required this.lessons,
  });
}
