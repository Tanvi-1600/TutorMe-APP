import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const TutorMeApp());
}

//-------------------------
// Main App
//-------------------------
class TutorMeApp extends StatelessWidget {
  const TutorMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TutorMe',
      theme: ThemeData(
        primaryColor: const Color(0xFF6C63FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          secondary: const Color(0xFFFFC107),
        ),
        scaffoldBackgroundColor: Colors.grey[100],
        fontFamily: 'Montserrat',
      ),
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

//-------------------------
// Login Screen
//-------------------------
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void login() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => BottomNavController(
          user: User(
            name: 'Alex',
            age: 18,
            location: 'Puerto Rico',
            skills: ['Math', 'Piano', 'Coding'],
            improveSkills: ['Science', 'Art'],
            email: emailController.text,
            credits: 1,
            timeZone: 'AST',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'TutorMe',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 40),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                      labelText: 'Email', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: passwordController,
                  decoration: const InputDecoration(
                      labelText: 'Password', border: OutlineInputBorder()),
                  obscureText: true,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: login,
                  child: const Text('Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//-------------------------
// User Model
//-------------------------
class User {
  String name;
  int age;
  String location;
  List<String> skills;
  List<String> improveSkills;
  String email;
  int credits;
  String timeZone;

  User({
    required this.name,
    required this.age,
    required this.location,
    required this.skills,
    required this.improveSkills,
    required this.email,
    this.credits = 1,
    required this.timeZone,
  });
}

//-------------------------
// Bottom Navigation Controller
//-------------------------
class BottomNavController extends StatefulWidget {
  final User user;
  const BottomNavController({super.key, required this.user});

  @override
  State<BottomNavController> createState() => _BottomNavControllerState();
}

class _BottomNavControllerState extends State<BottomNavController> {
  int _currentIndex = 0;
  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      DashboardScreen(user: widget.user),
      FindLessonScreen(),
      TeachLessonScreen(),
      InboxScreen(),
      ProfileScreen(user: widget.user),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() {
          _currentIndex = index;
        }),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Find Lesson'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Teach Lesson'),
          BottomNavigationBarItem(icon: Icon(Icons.mail), label: 'Inbox'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

//-------------------------
// Dashboard Screen
//-------------------------
class DashboardScreen extends StatelessWidget {
  final User user;
  const DashboardScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Help & Troubleshoot'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('• Email: support@tutorme.com'),
                      Text('• Instructions for using the app'),
                      Text('• Troubleshoot issues'),
                      Text('• How to request/offer lessons'),
                    ],
                  ),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
                  ],
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Instructions'),
                  content: const Text('Navigate the app using the bottom bar.\nSelect lessons to join or teach.\nCheck requests and messages in Inbox.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome, ${user.name}!', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Theme.of(context).colorScheme.secondary, Theme.of(context).colorScheme.primary]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Credits: ${user.credits}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                  const Icon(Icons.add, color: Colors.white),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Today\'s Lessons', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            LessonCard(
              title: 'Math with Alice',
              time: '10:00 AM (${user.timeZone})',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => JoinMeetingScreen(lessonName: 'Math with Alice')));
              },
            ),
            LessonCard(
              title: 'Piano with Bob',
              time: '1:00 PM (${user.timeZone})',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => JoinMeetingScreen(lessonName: 'Piano with Bob')));
              },
            ),
            LessonCard(
              title: 'Coding with Carol',
              time: '3:00 PM (${user.timeZone})',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => JoinMeetingScreen(lessonName: 'Coding with Carol')));
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => FindLessonScreen()));
                  },
                  child: const Text('Request Lesson'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => TeachLessonScreen()));
                  },
                  child: const Text('Offer a Lesson'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//-------------------------
// Lesson Card Widget
//-------------------------
class LessonCard extends StatelessWidget {
  final String title;
  final String time;
  final VoidCallback onTap;
  const LessonCard({super.key, required this.title, required this.time, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        leading: const Icon(Icons.book, size: 40, color: Color(0xFF6C63FF)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(time),
        trailing: ElevatedButton(
          onPressed: onTap,
          child: const Text('Join'),
        ),
      ),
    );
  }
}

//-------------------------
// Join Meeting Screen
//-------------------------
class JoinMeetingScreen extends StatefulWidget {
  final String lessonName;
  const JoinMeetingScreen({super.key, required this.lessonName});

  @override
  State<JoinMeetingScreen> createState() => _JoinMeetingScreenState();
}

class _JoinMeetingScreenState extends State<JoinMeetingScreen> {
  bool micOn = true;
  bool camOn = true;
  bool joined = false;
  int timerSeconds = 0;
  Timer? _timer;

  void startMeeting() {
    setState(() {
      joined = true;
      timerSeconds = 0;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        timerSeconds++;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.lessonName), backgroundColor: Theme.of(context).colorScheme.primary),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: joined
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Please wait until the host lets you in...', style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 12),
                  Text('Timer: $timerSeconds s'),
                  const SizedBox(height: 16),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            children: const [
                              Expanded(child: Placeholder(fallbackHeight: 100, fallbackWidth: double.infinity)),
                              SizedBox(height: 8),
                              Expanded(child: Placeholder(fallbackHeight: 100, fallbackWidth: double.infinity)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 2,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text('[Alice]: Hello!\n[You]: Hi!'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : Column(
                children: [
                  SwitchListTile(
                    title: const Text('Mic'),
                    value: micOn,
                    onChanged: (val) => setState(() => micOn = val),
                  ),
                  SwitchListTile(
                    title: const Text('Camera'),
                    value: camOn,
                    onChanged: (val) => setState(() => camOn = val),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: startMeeting,
                    child: const Text('Join Meeting'),
                  ),
                ],
              ),
      ),
    );
  }
}
//-------------------------
// Find Lesson Screen
//-------------------------
class FindLessonScreen extends StatelessWidget {
  FindLessonScreen({super.key});

  final List<String> names = ['Alice', 'Bob', 'Carol', 'David', 'Eva', 'Frank'];
  final List<String> skills = ['Math', 'Piano', 'Coding', 'Cooking', 'Science', 'Art'];
  final List<String> locations = ['USA', 'Puerto Rico', 'UK', 'Germany', 'Japan', 'India'];

  @override
  Widget build(BuildContext context) {
    final random = Random();

    List<Widget> lessonCards = List.generate(5, (index) {
      String name = names[random.nextInt(names.length)];
      String skill = skills[random.nextInt(skills.length)];
      String location = locations[random.nextInt(locations.length)];
      String time = '${9 + random.nextInt(8)}:00 ${random.nextBool() ? 'AM' : 'PM'}';
      return Card(
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: ListTile(
          leading: const Icon(Icons.book, size: 40, color: Color(0xFF6C63FF)),
          title: Text('$skill with $name'),
          subtitle: Text('$time ($location)'),
          trailing: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ScheduleLessonScreen(
                    tutorName: name,
                    skill: skill,
                    location: location,
                    time: time,
                  ),
                ),
              );
            },
            child: const Text('Schedule'),
          ),
        ),
      );
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Find Lesson'), backgroundColor: Theme.of(context).colorScheme.primary),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: lessonCards,
      ),
    );
  }
}

//-------------------------
// Schedule Lesson Screen
//-------------------------
class ScheduleLessonScreen extends StatefulWidget {
  final String tutorName;
  final String skill;
  final String location;
  final String time;

  const ScheduleLessonScreen({
    super.key,
    required this.tutorName,
    required this.skill,
    required this.location,
    required this.time,
  });

  @override
  State<ScheduleLessonScreen> createState() => _ScheduleLessonScreenState();
}

class _ScheduleLessonScreenState extends State<ScheduleLessonScreen> {
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  String timeZone = 'AST';

  Future<void> pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (date != null) setState(() => selectedDate = date);
  }

  Future<void> pickTime() async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (time != null) setState(() => selectedTime = time);
  }

  void confirmSchedule() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Lesson Scheduled!'),
        content: Text(
            '${widget.skill} with ${widget.tutorName}\nDate: ${selectedDate.toLocal().toString().split(' ')[0]}\nTime: ${selectedTime.format(context)} $timeZone'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Schedule Lesson'), backgroundColor: Theme.of(context).colorScheme.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Scheduling ${widget.skill} with ${widget.tutorName}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Select Date'),
              subtitle: Text(selectedDate.toLocal().toString().split(' ')[0]),
              onTap: pickDate,
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Select Time'),
              subtitle: Text(selectedTime.format(context)),
              onTap: pickTime,
            ),
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text('Time Zone'),
              subtitle: Text(timeZone),
              onTap: () {},
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: confirmSchedule,
              child: const Text('Confirm Schedule'),
            ),
          ],
        ),
      ),
    );
  }
}

//-------------------------
// Teach Lesson Screen
//-------------------------
class TeachLessonScreen extends StatelessWidget {
  const TeachLessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Teach Lesson'), backgroundColor: Theme.of(context).colorScheme.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            Text('Offer a lesson to earn credits', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            TeachingCard(skill: 'Math', example: 'Algebra Basics', credits: 2),
            TeachingCard(skill: 'Piano', example: 'Beginner Lessons', credits: 1),
            TeachingCard(skill: 'Cooking', example: 'Pasta 101', credits: 3),
          ],
        ),
      ),
    );
  }
}

class TeachingCard extends StatelessWidget {
  final String skill;
  final String example;
  final int credits;
  const TeachingCard({super.key, required this.skill, required this.example, required this.credits});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        leading: const Icon(Icons.school, size: 40, color: Color(0xFFFFC107)),
        title: Text(skill, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('Example: $example\nEarn $credits credits'),
        trailing: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CheckRequestsScreen(skill: skill),
              ),
            );
          },
          child: const Text('Check Requests'),
        ),
      ),
    );
  }
}

//-------------------------
// Check Requests Screen
//-------------------------
class CheckRequestsScreen extends StatelessWidget {
  final String skill;
  const CheckRequestsScreen({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    final requests = [
      {'name': 'Sarah', 'date': '2025-11-05', 'time': '10:00 AM'},
      {'name': 'David', 'date': '2025-11-06', 'time': '2:00 PM'},
    ];

    return Scaffold(
      appBar: AppBar(title: Text('$skill Requests'), backgroundColor: Theme.of(context).colorScheme.primary),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: requests.length,
        itemBuilder: (context, index) {
          final req = requests[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              title: Text('${req['name']} requested $skill'),
              subtitle: Text('Date: ${req['date']}, Time: ${req['time']}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(onPressed: () {}, child: const Text('Accept')),
                  const SizedBox(width: 8),
                  ElevatedButton(onPressed: () {}, child: const Text('Message')),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

//-------------------------
// Inbox Screen
//-------------------------
class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inbox'), backgroundColor: Theme.of(context).colorScheme.primary),
      body: Row(
        children: [
          Expanded(
            flex: 3,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                ListTile(
                  leading: Icon(Icons.message),
                  title: Text('Alice requested a Math lesson at 10:00 AM AST'),
                ),
                ListTile(
                  leading: Icon(Icons.message),
                  title: Text('Bob requested a Piano lesson at 1:00 PM AST'),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.grey[200],
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Reviews & Ratings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),
                  Text('Alice: ⭐⭐⭐⭐'),
                  Text('Bob: ⭐⭐⭐'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//-------------------------
// Profile Screen
//-------------------------
class ProfileScreen extends StatelessWidget {
  final User user;
  const ProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), backgroundColor: Theme.of(context).colorScheme.primary),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        color: Colors.green[50],
        child: Column(
          children: [
            CircleAvatar(radius: 60, child: Text(user.name[0], style: const TextStyle(fontSize: 36))),
            const SizedBox(height: 16),
            Text('${user.name}, ${user.age}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
            const SizedBox(height: 8),
            Text('Location: ${user.location}'),
            Text('Time Zone: ${user.timeZone}'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Skills: ${user.skills.join(', ')}'),
                  const SizedBox(height: 8),
                  Text('Looking to improve: ${user.improveSkills.join(', ')}'),
                  const SizedBox(height: 8),
                  Text('Email: ${user.email}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
