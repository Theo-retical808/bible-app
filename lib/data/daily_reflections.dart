class DailyReflection {
  final String quote;
  final String author;
  final String prompt;
  final String affirmation;
  final String breathingReminder;

  const DailyReflection({
    required this.quote,
    required this.author,
    required this.prompt,
    required this.affirmation,
    required this.breathingReminder,
  });
}

final List<DailyReflection> dailyReflections = [
  const DailyReflection(
    quote: 'You don\'t have to control your thoughts. You just have to stop letting them control you.',
    author: 'Dan Millman',
    prompt: 'What is one thing that made you feel calm today?',
    affirmation: 'I am worthy of peace and happiness.',
    breathingReminder: 'Take 3 deep breaths right now. Inhale peace, exhale tension.',
  ),
  const DailyReflection(
    quote: 'Almost everything will work again if you unplug it for a few minutes, including you.',
    author: 'Anne Lamott',
    prompt: 'What is one boundary you can set today to protect your energy?',
    affirmation: 'I give myself permission to rest without guilt.',
    breathingReminder: 'Try box breathing: 4 seconds in, 4 hold, 4 out, 4 hold.',
  ),
  const DailyReflection(
    quote: 'You are not a drop in the ocean. You are the entire ocean in a drop.',
    author: 'Rumi',
    prompt: 'What strength did you show today that you haven\'t acknowledged?',
    affirmation: 'I contain multitudes. I am more than my struggles.',
    breathingReminder: 'Place your hand on your heart. Breathe slowly 5 times.',
  ),
  const DailyReflection(
    quote: 'The wound is the place where the Light enters you.',
    author: 'Rumi',
    prompt: 'What difficult experience has taught you something valuable?',
    affirmation: 'My struggles are shaping me into someone stronger.',
    breathingReminder: 'Breathe in for 4, hold for 7, out for 8. Repeat 3 times.',
  ),
  const DailyReflection(
    quote: 'Be patient with yourself. Self-growth is tender; it\'s holy ground.',
    author: 'Stephen Covey',
    prompt: 'In what area of your life are you being too hard on yourself?',
    affirmation: 'I am a work in progress, and that is perfectly okay.',
    breathingReminder: 'Take a slow breath in through your nose, out through your mouth. 5 times.',
  ),
  const DailyReflection(
    quote: 'Not everything that weighs you down is yours to carry.',
    author: 'Unknown',
    prompt: 'What worry can you release today that isn\'t yours to solve?',
    affirmation: 'I release what I cannot control and focus on what I can.',
    breathingReminder: 'Belly breathing: hand on stomach, breathe deep so your hand rises. 6 breaths.',
  ),
  const DailyReflection(
    quote: 'Healing is not linear. Some days will be harder than others, and that\'s okay.',
    author: 'Unknown',
    prompt: 'What small act of kindness can you do for yourself today?',
    affirmation: 'I deserve the same compassion I give to others.',
    breathingReminder: 'Alternate nostril breathing: close right, breathe in left, switch, breathe out right.',
  ),
  const DailyReflection(
    quote: 'You are allowed to be both a masterpiece and a work in progress simultaneously.',
    author: 'Sophia Bush',
    prompt: 'What is one thing you like about yourself right now?',
    affirmation: 'I am enough exactly as I am today.',
    breathingReminder: 'Sigh it out: deep breath in, then audible sigh on the exhale. 3 times.',
  ),
  const DailyReflection(
    quote: 'Your calm mind is the ultimate weapon against your challenges.',
    author: 'Bryant McGill',
    prompt: 'What situation this week could benefit from a calmer response?',
    affirmation: 'I choose peace over perfection.',
    breathingReminder: 'Ocean breathing: breathe in through nose, out through mouth like fogging a mirror.',
  ),
  const DailyReflection(
    quote: 'It\'s okay to not be okay. It\'s okay to ask for help.',
    author: 'Unknown',
    prompt: 'Who is one person you trust enough to be honest with about how you feel?',
    affirmation: 'Asking for help is a sign of strength, not weakness.',
    breathingReminder: 'Count your breaths to 10, then start over. Continue for 2 minutes.',
  ),
];

DailyReflection getTodaysReflection() {
  final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
  return dailyReflections[dayOfYear % dailyReflections.length];
}
