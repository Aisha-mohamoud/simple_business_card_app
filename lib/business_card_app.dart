import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class BusinessCard extends StatelessWidget {
  const BusinessCard({super.key});

  // Function to launch URLs
  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(218, 201, 219, 223),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 49, 185, 247),
        elevation: 16,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        title: Text("Business Card"),
      ),

      body: Column(
        children: [
          Center(
            child: Container(
              margin: EdgeInsets.only(top: 60.0),

              child: CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage("images/profileImg.png"),
              ),
            ),
          ),
          SizedBox(height: 15.0),
          Text(
            'Alex mario',
            style: GoogleFonts.lobsterTwo(fontSize: 22.0, color: Colors.white),
          ),
          SizedBox(height: 15.0),
          Text(
            'Mobile App Developer',
            style: TextStyle(
              letterSpacing: 1.0,
              fontSize: 18.0,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 15.0),
          Container(
            margin: EdgeInsets.only(left: 22.0, right: 22.0),
            padding: EdgeInsets.only(left: 12.0, top: 15.0, bottom: 15.0),

            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 213, 235, 245),
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Row(
              children: [
                Icon(Icons.phone, color: Colors.cyan),
                SizedBox(width: 12.0),
                Text('+252 618946***'),
              ],
            ),
          ),
          SizedBox(height: 10.0),

          Container(
            margin: EdgeInsets.only(left: 22.0, right: 22.0),
            padding: EdgeInsets.only(left: 12.0, top: 15.0, bottom: 15.0),

            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 213, 235, 245),
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Row(
              children: [
                Icon(Icons.email, color: Colors.cyan),
                SizedBox(width: 12.0),
                Text('hayatsun78@gmail.com'),
              ],
            ),
          ),

          // social media icons and links
          SizedBox(height: 50.0),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const FaIcon(
                  FontAwesomeIcons.facebook,
                  color: Colors.blue,
                ),
                onPressed: () => _launchURL('https://www.facebook.com/share/1F2qz5zqEf/'),
              ),
              const SizedBox(width: 10),
              IconButton(
                icon: const FaIcon(
                  FontAwesomeIcons.instagram,
                  color: Colors.pink,
                ),
                onPressed: () =>
                    _launchURL('https://www.instagram.com/aisha_mahamud1?igsh=ZWY3YThuZ2cwbGJl'),
              ),
              const SizedBox(width: 10),
              IconButton(
                icon: const FaIcon(
                  FontAwesomeIcons.tiktok,
                  color: Colors.lightBlue,
                ),
                onPressed: () => _launchURL('https://www.tiktok.com/@aisha_0_04?_r=1&_t=ZM-917428S0KlP'),
              ),
              const SizedBox(width: 10),
              IconButton(
                icon: const FaIcon(
                  FontAwesomeIcons.linkedin,
                  color: Colors.blueAccent,
                ),
                onPressed: () =>
                    _launchURL('www.linkedin.com/in/aisha-mohamud-587021397'),
              ),
              const SizedBox(width: 10),
              IconButton(
                icon: const FaIcon(
                  FontAwesomeIcons.github,
                  color: Colors.black,
                ),
                onPressed: () => _launchURL('https://github.com/Aisha-mohamoud'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
