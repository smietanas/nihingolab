import 'package:flutter/material.dart';

class GeneralTopic {
  const GeneralTopic({
    required this.id,
    required this.label,
    required this.icon,
  });

  final String id;
  final String label;
  final IconData icon;
}

const List<GeneralTopic> generalTopics = [
  GeneralTopic(
    id: 'particles',
    label: 'Partykuły',
    icon: Icons.link_rounded,
  ),
  GeneralTopic(
    id: 'adjectives',
    label: 'Przymiotniki',
    icon: Icons.palette_rounded,
  ),
  GeneralTopic(
    id: 'verbs',
    label: 'Czasowniki',
    icon: Icons.directions_run_rounded,
  ),
  GeneralTopic(
    id: 'sukiKirai',
    label: 'Stopniowanie',
    icon: Icons.favorite_rounded,
  ),
  GeneralTopic(
    id: 'imasuArimasu',
    label: 'います / あります – żywe i nieżywe',
    icon: Icons.pets_rounded,
  ),
  GeneralTopic(
    id: 'pytania',
    label: 'Pytania – spis',
    icon: Icons.help_outline_rounded,
  ),
  GeneralTopic(
    id: 'totemoAmari',
    label: 'Bardzo i nie bardzo',
    icon: Icons.tune_rounded,
  ),
  GeneralTopic(
    id: 'cosKiedys',
    label: 'Coś, kiedyś, gdzieś itp.',
    icon: Icons.travel_explore_rounded,
  ),
  GeneralTopic(
    id: 'poniewazKara',
    label: 'Ponieważ / から',
    icon: Icons.chat_bubble_outline_rounded,
  ),
  GeneralTopic(
    id: 'days',
    label: 'Dni tygodnia',
    icon: Icons.calendar_today_rounded,
  ),
  GeneralTopic(
    id: 'months',
    label: 'Miesiące',
    icon: Icons.calendar_month_rounded,
  ),
  GeneralTopic(
    id: 'demonstratives',
    label: 'これ / それ / あれ\nこの / その / あの',
    icon: Icons.visibility_rounded,
  ),
];