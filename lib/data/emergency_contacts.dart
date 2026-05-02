class EmergencyContact {
  final String name;
  final String description;
  final String phoneNumber;
  final String? website;
  final bool isAvailable24_7;

  const EmergencyContact({
    required this.name,
    required this.description,
    required this.phoneNumber,
    this.website,
    this.isAvailable24_7 = false,
  });
}

class CalmingExercise {
  final String title;
  final String description;
  final List<String> steps;
  final int durationMinutes;

  const CalmingExercise({
    required this.title,
    required this.description,
    required this.steps,
    required this.durationMinutes,
  });
}

final List<EmergencyContact> emergencyContacts = [
  const EmergencyContact(
    name: 'NCMH Crisis Hotline',
    description: 'National Center for Mental Health — Philippines',
    phoneNumber: '0917-899-8727',
    isAvailable24_7: true,
  ),
  const EmergencyContact(
    name: 'Hopeline PH',
    description: 'Crisis support and suicide prevention',
    phoneNumber: '0917-558-4673',
    website: 'https://www.hopeline.ph',
    isAvailable24_7: true,
  ),
  const EmergencyContact(
    name: 'In Touch Community Services',
    description: 'Crisis line for emotional support',
    phoneNumber: '(02) 8893-7603',
    website: 'https://in-touch.org',
    isAvailable24_7: true,
  ),
  const EmergencyContact(
    name: 'Philippine Emergency',
    description: 'National emergency hotline',
    phoneNumber: '911',
    isAvailable24_7: true,
  ),
  const EmergencyContact(
    name: 'Philippine Red Cross',
    description: 'Disaster and emergency assistance',
    phoneNumber: '143',
    isAvailable24_7: true,
  ),
];

final List<CalmingExercise> calmingExercises = [
  const CalmingExercise(
    title: '5-4-3-2-1 Grounding',
    description: 'A sensory grounding technique to bring you back to the present moment.',
    durationMinutes: 3,
    steps: [
      'Take a deep breath and look around you.',
      'Name 5 things you can SEE.',
      'Name 4 things you can TOUCH.',
      'Name 3 things you can HEAR.',
      'Name 2 things you can SMELL.',
      'Name 1 thing you can TASTE.',
      'Take another deep breath. You are here. You are safe.',
    ],
  ),
  const CalmingExercise(
    title: 'Progressive Muscle Relaxation',
    description: 'Release physical tension by tensing and relaxing muscle groups.',
    durationMinutes: 5,
    steps: [
      'Find a comfortable position. Close your eyes.',
      'Tense your feet muscles tightly for 5 seconds, then release.',
      'Tense your calf muscles for 5 seconds, then release.',
      'Tense your thigh muscles for 5 seconds, then release.',
      'Tense your stomach muscles for 5 seconds, then release.',
      'Tense your hands into fists for 5 seconds, then release.',
      'Tense your arms for 5 seconds, then release.',
      'Tense your shoulders (shrug up) for 5 seconds, then release.',
      'Tense your face muscles for 5 seconds, then release.',
      'Take 3 deep breaths and notice how your body feels.',
    ],
  ),
  const CalmingExercise(
    title: 'Box Breathing',
    description: 'A simple breathing pattern to calm your nervous system.',
    durationMinutes: 4,
    steps: [
      'Sit comfortably with your back straight.',
      'Breathe in slowly through your nose for 4 seconds.',
      'Hold your breath for 4 seconds.',
      'Exhale slowly through your mouth for 4 seconds.',
      'Hold your breath for 4 seconds.',
      'Repeat this cycle 4 more times.',
      'Notice the calm settling into your body.',
    ],
  ),
];
