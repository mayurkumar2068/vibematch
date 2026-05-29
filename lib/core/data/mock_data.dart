import 'package:flutter/material.dart';

class MatchProfile {
  const MatchProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.bio,
    required this.distance,
    required this.compatibility,
    required this.interests,
    this.online = false,
  });

  final String id;
  final String name;
  final int age;
  final String bio;
  final String distance;
  final int compatibility;
  final List<String> interests;
  final bool online;
}

class OnboardingSlide {
  const OnboardingSlide({
    required this.icon,
    required this.title,
    required this.description,
    required this.gradient,
  });

  final IconData icon;
  final String title;
  final String description;
  final List<Color> gradient;
}

abstract final class MockData {
  static const onboardingSlides = [
    OnboardingSlide(
      icon: Icons.favorite,
      title: 'AI-Powered Matching',
      description:
          'Our advanced AI analyzes compatibility based on personality, interests, and values to find your perfect match',
      gradient: [Color(0xFF7C3AED), Color(0xFFEC4899)],
    ),
    OnboardingSlide(
      icon: Icons.auto_awesome,
      title: 'Smart Conversations',
      description:
          'Get personalized conversation starters and relationship advice powered by artificial intelligence',
      gradient: [Color(0xFFEC4899), Color(0xFF06B6D4)],
    ),
    OnboardingSlide(
      icon: Icons.chat_bubble_outline,
      title: 'Meaningful Connections',
      description:
          'Build real relationships with verified profiles and authentic conversations in a safe environment',
      gradient: [Color(0xFF06B6D4), Color(0xFF7C3AED)],
    ),
  ];

  static const matches = [
    MatchProfile(
      id: '1',
      name: 'Emma',
      age: 26,
      bio: 'Adventure seeker and coffee enthusiast ☕',
      distance: '2 km',
      compatibility: 95,
      interests: ['Travel', 'Photography'],
      online: true,
    ),
    MatchProfile(
      id: '2',
      name: 'Sophia',
      age: 24,
      bio: 'Fitness junkie | Cooking experiments 🍳',
      distance: '5 km',
      compatibility: 92,
      interests: ['Fitness', 'Cooking'],
      online: true,
    ),
    MatchProfile(
      id: '3',
      name: 'Olivia',
      age: 28,
      bio: 'Artist and music lover 🎨🎵',
      distance: '3 km',
      compatibility: 89,
      interests: ['Music', 'Art'],
    ),
    MatchProfile(
      id: '4',
      name: 'Ava',
      age: 25,
      bio: 'Bookworm seeking meaningful connections 📚',
      distance: '7 km',
      compatibility: 87,
      interests: ['Reading', 'Coffee'],
      online: true,
    ),
  ];

  static const stories = ['Emma', 'Sophia', 'Olivia', 'Ava', 'Mia'];

  static const interests = [
    'Travel', 'Music', 'Movies', 'Fitness', 'Cooking', 'Reading',
    'Photography', 'Art', 'Gaming', 'Dancing', 'Yoga', 'Hiking',
    'Food', 'Coffee', 'Wine', 'Tech', 'Fashion', 'Sports',
  ];

  static const compatibilityBreakdown = {
    'personality': 92,
    'interests': 88,
    'lifestyle': 94,
    'values': 96,
    'communication': 90,
  };

  static const aiInsights = [
    'Both value deep conversations and intellectual connection',
    'Shared passion for travel and exploring new cultures',
    'Similar morning person routines - great for compatibility',
    "Complementary personality types: you're organized, they're spontaneous",
  ];

  static const conversationStarters = [
    "I noticed you love photography! What's your favorite place you've captured?",
    "Your travel photos are amazing! What's next on your bucket list?",
    'Fellow coffee enthusiast here! Have you tried the new café downtown?',
  ];
}
