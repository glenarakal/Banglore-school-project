import 'package:flutter/material.dart';
import 'package:school_career/screens/school_detail_screen.dart';

class SchoolListScreen extends StatelessWidget {
  final String categoryName;

  const SchoolListScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    // Dummy data
    final schools = [
      {
        "name": "Delhi Public School",
        "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTXcPbQkvYJSt58LbIHkalQd2zhyLpCtbMBfw&s",
        "rating": 4.9,
        "distance": "3.1 km",
        "board": "CBSE",
        "address": "South Bangalore",
        "reviews": 120,
        "fees": "1,20,000"
      },
      {
        "name": "Inventure Academy",
        "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOHr3tMoFsWTiBVprM7nLTgspilp_ouIfFqw&s",
        "rating": 4.7,
        "distance": "1.8 km",
        "board": "ICSE",
        "address": "East Bangalore",
        "reviews": 85,
        "fees": "1,50,000"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schools.length,
        itemBuilder: (context, index) {
          final school = schools[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SchoolDetailScreen(
                      school: school,
                    ),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(16),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                    child: Image.network(
                      school['image'] as String,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            school['name'] as String,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.orange, size: 16),
                              const SizedBox(width: 4),
                              Text('${school['rating']}'),
                              const SizedBox(width: 16),
                              const Icon(Icons.location_on, color: Colors.grey, size: 16),
                              const SizedBox(width: 4),
                              Text(school['distance'] as String),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
