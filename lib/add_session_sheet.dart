import 'package:flutter/material.dart';

class AddSessionSheet extends StatelessWidget {
  AddSessionSheet({super.key});

  final TextEditingController titleController = TextEditingController();

  final TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Container(
      height: height * 0.65,
      padding: EdgeInsets.all(width * 0.06),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Handle
          Center(
            child: Container(
              width: width * 0.12,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          SizedBox(height: height * 0.015),

          // Heading and Close Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'New study session',
                style: TextStyle(
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),

              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: CircleAvatar(
                  radius: width * 0.045,
                  backgroundColor: const Color(0xFFF0EDF9),
                  child: Icon(
                    Icons.close,
                    size: width * 0.045,
                    color: const Color(0xFF41358C),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: height * 0.02),

          // Title TextField
          TextField(
            controller: titleController,
            decoration: InputDecoration(
              hintText: 'TITLE',
              filled: true,
              fillColor: const Color(0xFFF6F5FA),
              contentPadding: EdgeInsets.all(width * 0.04),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          SizedBox(height: height * 0.015),

          // Description TextField
          TextField(
            controller: descriptionController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Description',
              filled: true,
              fillColor: const Color(0xFFF6F5FA),
              contentPadding: EdgeInsets.all(width * 0.04),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          SizedBox(height: height * 0.02),

          // Date and Time
          Row(
            children: [
              // Date
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: height * 0.015),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFF41358C)),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: width * 0.04,
                        color: const Color(0xFF41358C),
                      ),

                      SizedBox(width: width * 0.02),

                      Text(
                        'Fri, 16 Oct',
                        style: TextStyle(
                          fontSize: width * 0.035,
                          color: const Color(0xFF41358C),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(width: width * 0.03),

              // Time
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: height * 0.015),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFF41358C)),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.access_time,
                        size: width * 0.04,
                        color: const Color(0xFF41358C),
                      ),

                      SizedBox(width: width * 0.02),

                      Text(
                        '5:00 PM',
                        style: TextStyle(
                          fontSize: width * 0.035,
                          color: const Color(0xFF41358C),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const Spacer(),

          // Add Session Button
          SizedBox(
            width: double.infinity,
            height: height * 0.065,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF41358C),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                'Add session',
                style: TextStyle(
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          SizedBox(height: height * 0.01),
        ],
      ),
    );
  }
}
