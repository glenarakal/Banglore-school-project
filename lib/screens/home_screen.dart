
import 'package:flutter/material.dart';
import 'package:school_career/screens/notifications_screen.dart';
import 'package:school_career/screens/school_list_screen.dart';
import 'package:school_career/screens/school_detail_screen.dart';

import '../widgets/school_card.dart';
import 'menu_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName; 
  const HomeScreen({super.key,required this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String? _selectedCity = "Bangalore";
  final List<String> _cities = [
    "Bangalore",
    "Indira Nagar",
    "Electronic City",
    "Malleshwaram",
    "Koramangala",
  ];

  final List<Map<String, dynamic>> menuItems = [
    {"title": "Preschool", "icon": Icons.child_care, "color": Colors.blue},
    {"title": "Daycare", "icon": Icons.family_restroom, "color": Colors.green},
    {"title": "Regular", "icon": Icons.school, "color": Colors.orange},
    {
      "title": "Montessori",
      "icon": Icons.auto_awesome_mosaic,
      "color": Colors.purple,
    },
    {"title": "Boarding", "icon": Icons.night_shelter, "color": Colors.red},
    {"title": "GCSE", "icon": Icons.menu_book, "color": Colors.teal},
    {"title": "ICSE", "icon": Icons.library_books, "color": Colors.indigo},
    {"title": "IB", "icon": Icons.public, "color": Colors.amber},
    {"title": "CBSE", "icon": Icons.book, "color": Colors.deepOrange},
    {"title": "STATE", "icon": Icons.map, "color": Colors.lightBlue},
    {"title": "South", "icon": Icons.location_on, "color": Colors.pink},
    {"title": "More", "icon": Icons.more_horiz, "color": Colors.grey},
  ];

  final List<Map<String, dynamic>> schools = [
    {
      "name": "Canadian International School",
      "image":
          "https://resources.finalsite.net/images/f_auto,q_auto/v1736147781/canadianinternationalschoolcom/hyp2g4jqg6ktr8folfpq/WelcometoCanadianInternationalSchoolBangalore.png",
      "rating": 4.8,
      "distance": "2.5 km",
    },
    {
      "name": "Stonehill International School",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQGTqyRERHp4cKZaqwCZUrsZHeN68BPFpgkfg&s",
      "rating": 4.9,
      "distance": "3.1 km",
    },
    {
      "name": "National Public School",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTuV7EAdQOgAg2iHPEshaGFeYPn3SaB4DLlHw&s",
      "rating": 4.7,
      "distance": "1.8 km",
    },
    {
      "name": "Global Academy",
      "image":
          "https://images.unsplash.com/photo-1522202176988-66273c2fd55f?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60",
      "rating": 4.6,
      "distance": "4.2 km",
    },
  ];


  final List<Map<String, dynamic>> colleges = [
    {
      "name": "National Public School",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTaSg-nfYcFwTU-XQnlFMdSRNmFbvRkbl7mbg&s",
      "rating": 4.8,
      "distance": "2.5 km",
    },
    {
      "name": "IB International School",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0I3FjmbiPOiJWuq_bdT_wilmvgdheOdcCkQ&s",
      "rating": 4.9,
      "distance": "3.1 km",
    },
    {
      "name": "St.Gregory School",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTuV7EAdQOgAg2iHPEshaGFeYPn3SaB4DLlHw&s",
      "rating": 4.7,
      "distance": "1.8 km",
    },
    {
      "name": "Global Academy",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTaSg-nfYcFwTU-XQnlFMdSRNmFbvRkbl7mbg&s",
      "rating": 4.6,
      "distance": "4.2 km",
    },
  ];
  
  final List<Map<String, dynamic>> residential = [
    {
      "name": "Jain Internation Residential School",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxf94DC2ik4ie_2FxQodkbCjdqyI2pr2hFyA&s",
      "rating": 4.8,
      "distance": "2.5 km",
    },
    {
      "name": "Canadian International School",
      "image":
          "https://resources.finalsite.net/images/f_auto,q_auto/v1736147781/canadianinternationalschoolcom/hyp2g4jqg6ktr8folfpq/WelcometoCanadianInternationalSchoolBangalore.png",
      "rating": 4.9,
      "distance": "3.1 km",
    },
    {
      "name": "The International SchooL Banglore",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTuV7EAdQOgAg2iHPEshaGFeYPn3SaB4DLlHw&s",
      "rating": 4.7,
      "distance": "1.8 km",
    },
    {
      "name": "Indus International School Banglore",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTaSg-nfYcFwTU-XQnlFMdSRNmFbvRkbl7mbg&s",
      "rating": 4.6,
      "distance": "4.2 km",
    },
  ];

   final List<Map<String, dynamic>> nearby = [
    {
      "name": "The national School",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTQ7HvWAv-7Iiqm7EWZA6Os2K0Q3fPVZ9JXIQ&s",
      "rating": 4.8,
      "distance": "2.5 km",
    },
    {
      "name": "Mallya Aditi International School",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTXcPbQkvYJSt58LbIHkalQd2zhyLpCtbMBfw&s",
      "rating": 4.9,
      "distance": "3.1 km",
    },
    {
      "name": "Inventure Academy",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOHr3tMoFsWTiBVprM7nLTgspilp_ouIfFqw&s",
      "rating": 4.7,
      "distance": "1.8 km",
    },
    {
      "name": "Greenwood High International School",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0I3FjmbiPOiJWuq_bdT_wilmvgdheOdcCkQ&s",
      "rating": 4.6,
      "distance": "4.2 km",
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('EduCare Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () { Navigator.pop(context); },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        titleSpacing: 0,
        leading: Builder(
          builder: (context) => Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () { Scaffold.of(context).openDrawer(); },
          ),
        ),
        ),
        title: Row(
          children: [
            const Text(
              'Care',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const Text(
              'ers',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Search coming soon'))); },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen())); },
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(
                'https://randomuser.me/api/portraits/men/1.jpg',
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Location and Greeting
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_pin,
                    size: 20,
                    color: Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: _selectedCity,
                    underline: Container(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    icon: const Icon(Icons.keyboard_arrow_down),
                    onChanged: (value) {
                      setState(() {
                        _selectedCity = value!;
                      });
                    },
                    items: _cities.map((city) {
                      return DropdownMenuItem(value: city, child: Text(city));
                    }).toList(),
                  ),
                  const Spacer(),
                   Text(
                    "Hi,${widget.userName} ",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search for schools, courses...',
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
              ),
            ),

            // Categories Section
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Text(
        "Categories",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: Colors.black87,
        ),
      ),
    ),
    const SizedBox(height: 8),
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, 
          childAspectRatio: 0.75, // Adjusted to prevent bottom overflow
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MenuDetailScreen(
                      title: menuItems[index]['title']!,
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: menuItems[index]['color']!.withOpacity(0.1),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: menuItems[index]['color']!.withOpacity(0.2),
                      ),
                      child: Icon(
                        menuItems[index]['icon']!,
                        size: 28,
                        color: menuItems[index]['color']!,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        menuItems[index]['title']!,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ),
  ],
),

            // Featured Schools
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Featured Schools",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => const SchoolListScreen(categoryName: "Featured Schools"))); },
                    child: const Text(
                      "See All",
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 16),
                itemCount: schools.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: SchoolCard(
                      name: schools[index]['name']!,
                      imageUrl: schools[index]['image']!,
                      rating: schools[index]['rating']!,
                      distance: schools[index]['distance']!,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SchoolDetailScreen(
                              school: {
                                'name': schools[index]['name']!,
                                'image': schools[index]['image']!,
                                'rating': schools[index]['rating']!.toString(),
                                'address':
                                    'Hennur Main Road, Bangalore, Karnataka 560043',
                                'board': 'CBSE',
                                'reviews': '153',
                                'fees': '1,53,000',
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            // COLLEGE SECTION OF HOME SCREEN
              Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Colleges",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "See All",
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ),
            // In your HomeScreen's build method, update the school list view:
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 16),
                itemCount: colleges.length,
                itemBuilder: (context, index) {
                  return SchoolCard(
                    name: colleges[index]['name']!,
                    imageUrl:colleges[index]['image']!,
                    rating: colleges[index]['rating']!,
                    distance: colleges[index]['distance']!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SchoolDetailScreen(
                            school: {
                              'name': colleges[index]['name']!,
                              'image': colleges[index]['image']!,
                              'rating': colleges[index]['rating']!.toString(),
                              'address':
                                  'Hennur Main Road, Bangalore, Karnataka 560043',
                              'board': 'CBSE',
                              'reviews': '153',
                              'fees': '1,53,000',
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            // RESIDENTIAL SCHOOL NEAR ME
              Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Residential School near me",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "See All",
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ),
           // In your HomeScreen's build method, update the school list view:
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 16),
                itemCount: residential.length,
                itemBuilder: (context, index) {
                  return SchoolCard(
                    name: residential[index]['name']!,
                    imageUrl: residential[index]['image']!,
                    rating: residential[index]['rating']!,
                    distance: residential[index]['distance']!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SchoolDetailScreen(
                            school: {
                              'name': residential[index]['name']!,
                              'image': residential[index]['image']!,
                              'rating': residential[index]['rating']!.toString(),
                              'address':
                                  'Hennur Main Road, Bangalore, Karnataka 560043',
                              'board': 'CBSE',
                              'reviews': '153',
                              'fees': '1,53,000',
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            // Top Schools in your city
              Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Top Schools in your city",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "See All",
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ),
          // In your HomeScreen's build method, update the school list view:
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 16),
                itemCount:nearby.length,
                itemBuilder: (context, index) {
                  return SchoolCard(
                    name: nearby[index]['name']!,
                    imageUrl: nearby[index]['image']!,
                    rating: nearby[index]['rating']!,
                    distance: nearby[index]['distance']!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SchoolDetailScreen(
                            school: {
                              'name': nearby[index]['name']!,
                              'image': nearby[index]['image']!,
                              'rating': nearby[index]['rating']!.toString(),
                              'address':
                                  'Hennur Main Road, Bangalore, Karnataka 560043',
                              'board': 'CBSE',
                              'reviews': '153',
                              'fees': '1,53,000',
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            

            // Popular Courses
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Popular Courses",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "See All",
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  _buildCourseItem(
                    "CBSE Full Curriculum",
                    "12 Months Course",
                    "₹15,000",
                  ),
                  const SizedBox(height: 12),
                  _buildCourseItem(
                    "IB Diploma Program",
                    "24 Months Course",
                    "₹28,000",
                  ),
                  const SizedBox(height: 12),
                  _buildCourseItem(
                    "Montessori Training",
                    "6 Months Certification",
                    "₹9,500",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.orange,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(fontSize: 12),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.school_outlined),
              activeIcon: Icon(Icons.school),
              label: "Leads",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.library_books_outlined),
              activeIcon: Icon(Icons.library_books),
              label: "Stocks",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              activeIcon: Icon(Icons.chat_bubble),
              label: "Pay",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: "News",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.more),
            activeIcon: Icon(Icons.more_horiz_rounded),
            label: "More"
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCourseItem(String title, String duration, String price) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.menu_book, color: Colors.orange),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  duration,
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ),
          Text(
            price,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.orange,
            ),
          ),
        ],
      ),
    );
  }
}
