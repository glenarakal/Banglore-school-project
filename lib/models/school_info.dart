class School {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final String distance;
  final String location;
  final String affiliation;
  final String type; // "school", "college", or "residential"
  final Map<String, dynamic> fees;
  final Map<String, dynamic> infrastructure;
  final Map<String, dynamic> academics;

  School({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.distance,
    required this.location,
    required this.affiliation,
    required this.type,
    required this.fees,
    required this.infrastructure,
    required this.academics,
  });

  // Helper method to create from your existing map structure
  factory School.fromMap(Map<String, dynamic> map, {required String type}) {
    return School(
      id: '${map['name']}_${DateTime.now().millisecondsSinceEpoch}',
      name: map['name'] ?? 'Unknown School',
      imageUrl: map['image'] ?? '',
      rating: map['rating']?.toDouble() ?? 0.0,
      distance: map['distance'] ?? '0 km',
      location: 'Hennur Main Road, Bangalore, Karnataka 5600',
      affiliation: 'CBSE',
      type: type,
      fees: {
        'Tuition Fee': 100000,
        'Admission Fee': 25000,
        'Books & Supplies': 14000,
        'Transport Fee': 15000,
      },
      infrastructure: {
        'Campus Size': '10 acres',
        'Classrooms': '40+',
        'Laboratories': 'Yes',
        'Library': 'Yes',
        'Playground': 'Yes',
        'Auditorium': 'Yes',
        'Smart Board': 'Yes',
        'Medical Room': 'Yes',
        'CCTV': 'Yes',
        'Wi-Fi': 'Yes',
      },
      academics: {
        'Type': 'Day School',
        'Grades': 'Nursery till 12',
        'Language': 'English',
        'Activities': 'Swimming, Football',
        'AC': 'No',
        'Transport': 'No',
        'Student-Teacher Ratio': '30:1',
        'Minimum Age': '3 years',
        'Established': '1965',
      },
    );
  }
}
