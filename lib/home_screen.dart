import 'package:flutter/material.dart';
import 'package:study_nest/add_session_sheet.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Map<String, String>> sessions = [
    {
      'title': 'Data Structures revision',
      'description': 'Chapters 4–5, practice tree problems',
      'date': 'Mon, 12 Oct',
      'time': '4:00 PM',
      'status': 'Pending',
    },
    {
      'title': 'Flutter quiz prep',
      'description': 'Review ListView and Navigator',
      'date': 'Tue, 13 Oct',
      'time': '6:30 PM',
      'status': 'Pending',
    },
    {
      'title': 'Calculus problem set',
      'description': 'Exercise 7.2, questions 1–10',
      'date': 'Wed, 14 Oct',
      'time': '10:00 AM',
      'status': 'Done',
    },
    {
      'title': 'Group project meeting',
      'description': 'Finalize slides with the team',
      'date': 'Thu, 15 Oct',
      'time': '2:00 PM',
      'status': 'Pending',
    },
  ];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color.fromRGBO(246, 245, 250, 1),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(width * 0.05),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF41358C),
                    Color(0xFF6250C7),
                    Color(0xFF9480E9),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.035),

                  Text(
                    'StudyNest',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: width * 0.035,
                    ),
                  ),

                  SizedBox(height: height * 0.005),

                  Text(
                    'Hello, Taba!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: width * 0.065,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    "You have 3 sessions planned.",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: width * 0.032,
                    ),
                  ),

                  SizedBox(height: height * 0.025),

                  // Session Statistics
                  Row(
                    children: [
                      Expanded(child: summaryCard('4', 'Total', width)),

                      SizedBox(width: width * 0.025),

                      Expanded(child: summaryCard('3', 'Pending', width)),

                      SizedBox(width: width * 0.025),

                      Expanded(child: summaryCard('1', 'Done', width)),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.025),

            // Section Heading
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.045),
              child: Text(
                'Upcoming sessions',
                style: TextStyle(
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),

            SizedBox(height: height * 0.015),

            // Sessions List
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: width * 0.045),
                itemCount: sessions.length,
                itemBuilder: (context, index) {
                  final session = sessions[index];

                  bool isDone = session['status'] == 'Done';

                  return Container(
                    margin: EdgeInsets.only(bottom: height * 0.018),
                    padding: EdgeInsets.all(width * 0.04),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(102),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title and Status
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                session['title']!,
                                style: TextStyle(
                                  fontSize: width * 0.039,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ),

                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: width * 0.025,
                                vertical: height * 0.005,
                              ),
                              decoration: BoxDecoration(
                                color: isDone
                                    ? const Color(0xFFDDF5E8)
                                    : const Color(0xFFFFF0C7),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                session['status']!,
                                style: TextStyle(
                                  fontSize: width * 0.028,
                                  fontWeight: FontWeight.w600,
                                  color: isDone
                                      ? const Color(0xFF26845B)
                                      : const Color(0xFF96701D),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: height * 0.006),

                        // Description
                        Text(
                          session['description']!,
                          style: TextStyle(
                            fontSize: width * 0.032,
                            color: Colors.grey.shade600,
                          ),
                        ),

                        SizedBox(height: height * 0.008),

                        // Date and Time
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today_outlined,
                              size: width * 0.035,
                              color: Colors.grey,
                            ),

                            SizedBox(width: width * 0.015),

                            Text(
                              session['date']!,
                              style: TextStyle(
                                fontSize: width * 0.030,
                                color: Colors.grey.shade600,
                              ),
                            ),

                            SizedBox(width: width * 0.035),

                            Icon(
                              Icons.access_time,
                              size: width * 0.035,
                              color: Colors.grey,
                            ),

                            SizedBox(width: width * 0.015),

                            Text(
                              session['time']!,
                              style: TextStyle(
                                fontSize: width * 0.030,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) {
              return AddSessionSheet();
            },
          );
        },
        backgroundColor: const Color(0xFFF4AC3D),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.black87),
      ),
    );
  }

  // Card
  Widget summaryCard(String number, String title, double width) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: width * 0.035),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Text(
            number,
            style: TextStyle(
              fontSize: width * 0.065,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF6250C7),
            ),
          ),

          Text(
            title,
            style: TextStyle(
              fontSize: width * 0.032,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
