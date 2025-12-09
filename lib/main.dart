import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(MyProfileCardApp());

class MyProfileCardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Profile Card',
      home: const ProfileHomePage(),
    );
  }
}

class ProfileHomePage extends StatelessWidget {
  const ProfileHomePage({Key? key}) : super(key: key);

  // Nude color palette (based on your image)
  final Color nudeLight = const Color(0xFFE8D0C5);
  final Color nudeMedium = const Color(0xFFD7AFA4);
  final Color nudeDark = const Color.fromARGB(255, 203, 153, 145);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: nudeLight,
      appBar: AppBar(
        backgroundColor: nudeMedium,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),                          
        ),
        title: Text(
          "My Profile",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),

      body: Center(
        child: Container(
          width: 340,
          padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(2, 5),
              ),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: nudeDark, width: 2),
                ),
                child: const CircleAvatar(
                  radius: 55,
                  backgroundImage: AssetImage("images/profile.jpg"),
                ),
              ),

              const SizedBox(height: 15),

              Text(
                "Imene Amirat",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: nudeDark,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                "Master 2 Software Engineering Student",
                style: TextStyle(
                  fontSize: 17,
                  color: Color(0xFF8A6E68),
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 20),
              const Divider(),

              _buildField(Icons.phone, "+33 7 51 52 39 83"),

              _buildField(Icons.email, "imene.amirate@gmail.com"),

              _buildField(Icons.link, "linkedin.com/in/imene-amirat"),

              _buildField(Icons.code, "github.com/Imene-Amirat"),

              _buildField(Icons.location_on, "Montpellier, France"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFFB78A83), size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16, color: Color(0xFF8A6E68)),
            ),
          ),
        ],
      ),
    );
  }
}
