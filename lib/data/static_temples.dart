import '../models/temple_model.dart';

final List<Temple> staticTemples = [
  Temple(
    id: '1',
    name: 'Kashi Vishwanath',
    location: 'Varanasi, Uttar Pradesh',
    description: 'One of the most famous Hindu temples dedicated to Lord Shiva.',
    images: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/04/Kashi_Vishwanath_Temple_Varanasi.jpg/640px-Kashi_Vishwanath_Temple_Varanasi.jpg'
    ],
    openTime: '3:00 AM - 11:00 PM',
    bestDays: ['Monday', 'Saturday'],
    crowdPattern: CrowdPattern(
      morning: 'Heavy',
      afternoon: 'Moderate',
      evening: 'Heavy',
    ),
    darshanTypes: ['General', 'VIP', 'Sugam'],
    rules: TempleRules(
      mobileAllowed: false,
      cameraAllowed: false,
      dressCode: 'Traditional wear recommended',
    ),
    seniorSupport: SeniorSupport(
      wheelchair: true,
      priorityDarshan: true,
    ),
    festivalNotes: ['Mahashivratri is very crowded', 'Shravan month sees high footfall'],
    lastUpdated: DateTime.now().toIso8601String(),
  ),
  Temple(
    id: '2',
    name: 'Tirumala Tirupati Balaji',
    location: 'Tirumala, Andhra Pradesh',
    description: 'A landmark Vaishnavite temple dedicated to Lord Venkateswara.',
    images: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Tirumala_090615.jpg/640px-Tirumala_090615.jpg'
    ],
    openTime: '2:30 AM - 1:30 AM',
    bestDays: ['Tuesday', 'Wednesday'],
    crowdPattern: CrowdPattern(
      morning: 'Very Heavy',
      afternoon: 'Heavy',
      evening: 'Very Heavy',
    ),
    darshanTypes: ['Sarva Darshan', 'Special Entry (\$300)', 'Divya Darshan'],
    rules: TempleRules(
      mobileAllowed: false,
      cameraAllowed: false,
      dressCode: 'Traditional wear mandatory',
    ),
    seniorSupport: SeniorSupport(
      wheelchair: true,
      priorityDarshan: true,
    ),
    festivalNotes: ['Brahmotsavam is the main festival'],
    lastUpdated: DateTime.now().toIso8601String(),
  ),
  Temple(
    id: '3',
    name: 'Somnath Temple',
    location: 'Prabhas Patan, Gujarat',
    description: 'Speculated to be the first among the twelve Jyotirlinga shrines of Shiva.',
    images: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d4/Somnath_Mandir.jpg/640px-Somnath_Mandir.jpg'
    ],
    openTime: '6:00 AM - 9:30 PM',
    bestDays: ['Monday'],
    crowdPattern: CrowdPattern(
      morning: 'Moderate',
      afternoon: 'Light',
      evening: 'Light (Aarti time is Crowded)',
    ),
    darshanTypes: ['General'],
    rules: TempleRules(
      mobileAllowed: false,
      cameraAllowed: false,
      dressCode: 'Modest clothing',
    ),
    seniorSupport: SeniorSupport(
      wheelchair: true,
      priorityDarshan: false,
    ),
    festivalNotes: ['Kartik Purnima fair'],
    lastUpdated: DateTime.now().toIso8601String(),
  ),
];
