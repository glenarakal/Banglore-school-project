// import 'package:flutter/material.dart';

// class SchoolDetailScreen extends StatelessWidget {
//   final Map<String, dynamic> school;

//   const SchoolDetailScreen({super.key, required this.school});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('School Profile'),
//         actions: [
//           IconButton(icon: const Icon(Icons.share), onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sharing school info...'))); }),
//           IconButton(icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_border), onPressed: () { setState(() { _isBookmarked = !_isBookmarked; }); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_isBookmarked ? 'Saved to Bookmarks' : 'Removed from Bookmarks'))); }),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Header Image
//             Container(
//               height: 200,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 image: DecorationImage(
//                   image: NetworkImage(school['image']),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),

//             // School Info Section
//             Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         school['name'],
//                         style: const TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 8,
//                           vertical: 4,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.green[50],
//                           borderRadius: BorderRadius.circular(4),
//                         ),
//                         child: Text(
//                           school['board'],
//                           style: TextStyle(
//                             color: Colors.green[800],
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     '${school['address']}',
//                     style: TextStyle(color: Colors.grey[600]),
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       Icon(Icons.star, color: Colors.orange, size: 20),
//                       Text(
//                         ' ${school['rating']} (${school['reviews']} reviews)',
//                         style: const TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     '₹${school['fees']}/year',
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.blue,
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.green,
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => ApplicationFormScreen(schoolName: widget.schoolName))); },
//                       child: const Text(
//                         'Call Now',
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // Tab Section
//             const Divider(height: 1),
//             SizedBox(
//               height: 50,
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: TextButton(
//                       onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => ApplicationFormScreen(schoolName: widget.schoolName))); },
//                       child: const Text('Basic Info'),
//                     ),
//                   ),
//                   Expanded(
//                     child: TextButton(
//                       onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => ApplicationFormScreen(schoolName: widget.schoolName))); },
//                       child: const Text('Images'),
//                     ),
//                   ),
//                   Expanded(
//                     child: TextButton(
//                       onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => ApplicationFormScreen(schoolName: widget.schoolName))); },
//                       child: const Text('Fee Structure'),
//                     ),
//                   ),
//                   Expanded(
//                     child: TextButton(
//                       onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => ApplicationFormScreen(schoolName: widget.schoolName))); },
//                       child: const Text('Contact'),
//                     ),
//                   ),
//                   Expanded(
//                     child: TextButton(
//                       onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => ApplicationFormScreen(schoolName: widget.schoolName))); },
//                       child: const Text('Reviews'),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const Divider(height: 1),

//             // Basic Info Content
//             Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Basic Information',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 16),
//                   _buildInfoRow('Type', 'Day School'),
//                   _buildInfoRow('Grades', 'Nursery till 12th'),
//                   _buildInfoRow('Language', 'English'),
//                   _buildInfoRow('Activities', 'Swimming, Football'),
//                   _buildInfoRow('AC Classrooms', 'No'),
//                   _buildInfoRow('Transportation', 'Available'),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildInfoRow(String title, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 120,
//             child: Text(
//               title,
//               style: const TextStyle(
//                 fontWeight: FontWeight.bold,
//                 color: Colors.grey,
//               ),
//             ),
//           ),
//           Expanded(child: Text(value)),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:school_career/screens/application_form_screen.dart';

class SchoolDetailScreen extends StatefulWidget {
  final Map<String, dynamic> school;

  const SchoolDetailScreen({super.key, required this.school});

  @override
  State<SchoolDetailScreen> createState() => _SchoolDetailScreenState();
}

class _SchoolDetailScreenState extends State<SchoolDetailScreen> {
  bool _isBookmarked = false;
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('School Profile'),
        actions: [
          IconButton(icon: const Icon(Icons.share), onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sharing school info...'))); }),
          IconButton(icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_border), onPressed: () { setState(() { _isBookmarked = !_isBookmarked; }); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_isBookmarked ? 'Saved to Bookmarks' : 'Removed from Bookmarks'))); }),
        ],
      ),
      body: Column(
        children: [
          // Header Image
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(widget.school['image']),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // School Info Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.school['name'],
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        widget.school['board'],
                        style: TextStyle(
                          color: Colors.green[800],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.school['address']}',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 20),
                    Text(
                      ' ${widget.school['rating']} (${widget.school['reviews']} reviews)',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '₹${widget.school['fees']}/year',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => ApplicationFormScreen(schoolName: widget.school['name'] as String))); },
                    child: const Text(
                      'Call Now',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Tab Section
          const Divider(height: 1),
          SizedBox(
            height: 50,
            child: Row(
              children: [
                _buildTabButton(0, 'Basic Info'),
                _buildTabButton(1, 'Images'),
                _buildTabButton(2, 'Fee Structure'),
                _buildTabButton(3, 'Contact'),
                _buildTabButton(4, 'Reviews'),
              ],
            ),
          ),
          const Divider(height: 1),

          // Tab Content
          Expanded(child: _buildTabContent()),
        ],
      ),
    );
  }

  Widget _buildTabButton(int index, String text) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: _selectedTabIndex == index
              ? Colors.blue
              : Colors.grey,
        ),
        onPressed: () => setState(() => _selectedTabIndex = index),
        child: Text(text),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTabIndex) {
      case 0:
        return _buildBasicInfoContent();
      case 1:
        return _buildImagesContent();
      case 2:
        return _buildFeeStructureContent();
      case 3:
        return _buildContactContent();
      case 4:
        return _buildReviewsContent();
      default:
        return Container();
    }
  }

  Widget _buildBasicInfoContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Basic Information',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildInfoRow('Type', widget.school['type'] ?? 'Day School'),
          _buildInfoRow(
            'Grades',
            widget.school['grades'] ?? 'Nursery till 12th',
          ),
          _buildInfoRow('Language', widget.school['language'] ?? 'English'),
          _buildInfoRow(
            'Activities',
            widget.school['activities'] ?? 'Swimming, Football',
          ),
          _buildInfoRow(
            'AC Classrooms',
            widget.school['hasAC'] == true ? 'Yes' : 'No',
          ),
          _buildInfoRow(
            'Transportation',
            widget.school['transportation'] ?? 'Available',
          ),
        ],
      ),
    );
  }

  Widget _buildImagesContent() {
    // Replace with your actual images data
    final images =
        widget.school['images'] ??
        [
          'https://picsum.photos/500/300?random=1',
          'https://picsum.photos/500/300?random=2',
        ];

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: images.length,
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(images[index], fit: BoxFit.cover),
        );
      },
    );
  }

  Widget _buildFeeStructureContent() {
    // Replace with your actual fee data
    final fees =
        widget.school['feeDetails'] ??
        {
          'Annual Fee': '₹1,53,000',
          'Admission Fee': '₹25,000',
          'Transport Fee': '₹15,000',
          'Tuition Fee': '₹1,00,000',
          'Books & Supplies': '₹14,000',
        };

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Fee Structure',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...fees.entries.map((entry) => _buildFeeItem(entry.key, entry.value)),
        ],
      ),
    );
  }

  Widget _buildContactContent() {
    return Center(child: Text('Contact Content for ${widget.school['name']}'));
  }

  Widget _buildReviewsContent() {
    return Center(child: Text('Reviews Content for ${widget.school['name']}'));
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildFeeItem(String title, String amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
