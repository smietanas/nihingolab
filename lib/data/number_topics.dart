import 'package:flutter/material.dart';

class NumberTopic {
  const NumberTopic({
    required this.id,
    required this.label,
    required this.icon,
  });

  final String id;
  final String label;
  final IconData icon;
}

const List<NumberTopic> numberTopics = [
  NumberTopic(id: 'numbers', label: 'Liczby', icon: Icons.calculate_rounded),
  NumberTopic(
    id: 'timesCount',
    label: 'Ilość razy',
    icon: Icons.repeat_rounded,
  ),
  NumberTopic(id: 'age', label: 'Wiek', icon: Icons.cake_rounded),
  NumberTopic(id: 'hours', label: 'Godziny', icon: Icons.schedule_rounded),
  NumberTopic(id: 'minutes', label: 'Minuty', icon: Icons.timer_rounded),
  NumberTopic(
    id: 'hourCount',
    label: 'Ilość godzin',
    icon: Icons.av_timer_rounded,
  ),
  NumberTopic(
    id: 'monthDay',
    label: 'Który dzień w miesiącu',
    icon: Icons.today_rounded,
  ),
  NumberTopic(
    id: 'dayCount',
    label: 'Ilość dni',
    icon: Icons.date_range_rounded,
  ),
  NumberTopic(
    id: 'weekCount',
    label: 'Ilość tygodni',
    icon: Icons.date_range_rounded,
  ),
  NumberTopic(
    id: 'monthName',
    label: 'Który miesiąc',
    icon: Icons.calendar_month_rounded,
  ),
  NumberTopic(
    id: 'monthCount',
    label: 'Ilość miesięcy',
    icon: Icons.calendar_view_month_rounded,
  ),
  NumberTopic(
    id: 'yearCount',
    label: 'Ilość lat',
    icon: Icons.event_repeat_rounded,
  ),
  NumberTopic(
    id: 'ordinal',
    label: 'Liczebniki porządkowe',
    icon: Icons.format_list_numbered_rounded,
  ),
  NumberTopic(
    id: 'classMachines',
    label: 'Klasyfikatory maszyny',
    icon: Icons.directions_car_rounded,
  ),
  NumberTopic(
    id: 'classFlat',
    label: 'Klasyfikatory płaskie',
    icon: Icons.credit_card_rounded,
  ),
  NumberTopic(
    id: 'classLong',
    label: 'Klasyfikatory długie',
    icon: Icons.straighten_rounded,
  ),
  NumberTopic(
    id: 'classPeople',
    label: 'Klasyfikatory ludzie',
    icon: Icons.people_rounded,
  ),
  NumberTopic(
    id: 'classRound',
    label: 'Klasyfikatory okrągłe',
    icon: Icons.circle_outlined,
  ),
  NumberTopic(
    id: 'classSquare',
    label: 'Klasyfikatory kanciaste',
    icon: Icons.square_outlined,
  ),
  NumberTopic(
    id: 'classDrinks',
    label: 'Klasyfikatory napoje',
    icon: Icons.local_cafe_rounded,
  ),
];
