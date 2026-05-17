class Event {
  final String id;
  final String title;
  final String location;
  final String dateLabel;
  final String description;
  final int goingCount;
  final String organizer;

  const Event({
    required this.id,
    required this.title,
    required this.location,
    required this.dateLabel,
    required this.description,
    required this.goingCount,
    required this.organizer,
  });
}

// ─── Sample data ─────────────────────────────────────────────────────────────

final sampleEvents = [
  const Event(
    id: '1',
    title: 'Ram Fishing Trip',
    location: 'Wollongong',
    dateLabel: 'Wed 19th Nov',
    organizer: 'Ram',
    goingCount: 10,
    description:
        "I'm looking for people to join me on a fishing trip to Wollongong this Wednesday. I've got a rod and reel so no need to stress about gear if you don't have. But feel free to bring gear if you already have it.",
  ),
  const Event(
    id: '2',
    title: 'Bondi Beach Volleyball',
    location: 'Bondi Beach',
    dateLabel: 'Sat 23rd Nov',
    organizer: 'Priya',
    goingCount: 8,
    description:
        "Casual beach volleyball at Bondi! All levels welcome. We'll split into teams on the day. Bring sunscreen and water.",
  ),
  const Event(
    id: '3',
    title: 'Blue Mountains Hike',
    location: 'Katoomba',
    dateLabel: 'Sun 24th Nov',
    organizer: 'Sanjay',
    goingCount: 5,
    description:
        "Morning hike through the Blue Mountains. Meeting at Katoomba station at 8am. Moderate difficulty — good shoes required.",
  ),
];
