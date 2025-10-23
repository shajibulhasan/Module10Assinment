import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: CoursePage());
  }
}

class CoursePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: CourseCard(
                    image: 'images/1.png',
                    title: 'Full Stack Web Development with JavaScript (MERN)',
                    batch: 'ব্যাচ ১১',
                    seats: '৬ সিট বাকি',
                    days: '৬ দিন বাকি',
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: CourseCard(
                    image: 'images/2.jpg',
                    title:
                        'Full Stack Web Development with Python, Django & React',
                    batch: 'ব্যাচ ৮৬',
                    seats: '৮ সিট বাকি',
                    days: '৪০ দিন বাকি',
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: CourseCard(
                    image: 'images/3.jpg',
                    title: 'Full Stack Web Development with ASP.Net Core',
                    batch: 'ব্যাচ ৭',
                    seats: '৭৫ সিট বাকি',
                    days: '৩৯ দিন বাকি',
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: CourseCard(
                    image: 'images/4.jpg',
                    title: 'SQA: Manual & Automated Testing',
                    batch: 'ব্যাচ ১৩',
                    seats: '৫৫ সিট বাকি',
                    days: '৪১ দিন বাকি',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final String image;
  final String title;
  final String batch;
  final String seats;
  final String days;

  CourseCard({
    required this.image,
    required this.title,
    required this.batch,
    required this.seats,
    required this.days,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Image.asset(
              image,
              height: 110,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _tagBox(batch),
                    SizedBox(width: 4),
                    _infoTag(Icons.event_seat, seats),
                    SizedBox(width: 4),
                    _infoTag(Icons.timer, days),
                  ],
                ),

                Divider(height: 16, thickness: 1, color: Colors.grey.shade300),

                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    foregroundColor: Colors.black87,
                    minimumSize: Size(double.infinity, 32),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text('বিস্তারিত দেখুন →'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tagBox(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 8,
          fontWeight: FontWeight.w600,
          color: Colors.grey[700],
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _infoTag(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 8, color: Colors.grey[700]),
        SizedBox(width: 1),
        Text(text, style: TextStyle(fontSize: 8, color: Colors.grey[700]
        ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
