import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Lab-4 Mobile App Tasks",
      color: Colors.blue,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Avatars Demo'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: ProfileAvatar(
              // local asset image (falls back to initials if missing)
              imageProvider: const AssetImage('assets/images/profile.png'),
              initials: 'AL',
              radius: 18,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            Center(
              child: Column(
                children: [
                  // Network image avatar in the body
                  ProfileAvatar(
                    imageProvider: const NetworkImage('https://example.com/profile.jpg'),
                    initials: 'AL',
                    radius: 48,
                  ),
                  const SizedBox(height: 8),
                  const Text('Welcome, Alice'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    elevation: 4,
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Text('A', style: TextStyle(color: Colors.white)),
                      ),
                      title: const Text('Alice Johnson'),
                      subtitle: const Text('Reg No. 12345'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    elevation: 6,
                    color: Colors.green[50],
                    child: ListTile(
                      leading: const Icon(Icons.person, size: 36, color: Colors.green),
                      title: Text('Bob Smith', style: TextStyle(color: Colors.green[900])),
                      subtitle: const Text('Reg No. 67890'),
                      trailing: const Icon(Icons.call, color: Colors.green),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    color: Colors.red,
                    padding: const EdgeInsets.all(20.0),
                    margin: const EdgeInsets.symmetric(vertical: 50.0, horizontal: 10.0),
                  ),
                  Expanded(
                    child: Card(
                      child: Column(
                        children: [
                          const ListTile(
                            title: Text("Flight"),
                            subtitle: Text("Book your flight"),
                            leading: Icon(Icons.flight, size: 50, color: Colors.blue),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Card(
                      child: Column(
                        children: [
                          const ListTile(
                            title: Text("Hotel"),
                            subtitle: Text("Find your stay"),
                            leading: Icon(Icons.hotel, size: 50, color: Colors.orange),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Card(
                      child: Column(
                        children: [
                          const ListTile(
                            title: Text("Car Rental"),
                            subtitle: Text("Rent a car"),
                            leading: Icon(Icons.directions_car, size: 50, color: Colors.green),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileAvatar extends StatefulWidget {
  final ImageProvider? imageProvider;
  final String initials;
  final double radius;

  const ProfileAvatar({
    Key? key,
    this.imageProvider,
    required this.initials,
    this.radius = 20,
  }) : super(key: key);

  @override
  _ProfileAvatarState createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<ProfileAvatar> {
  bool _hasImage = false;
  ImageStream? _stream;
  ImageStreamListener? _listener;

  @override
  void initState() {
    super.initState();
    _resolveImage();
  }

  @override
  void didUpdateWidget(covariant ProfileAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageProvider != widget.imageProvider) {
      _resolveImage();
    }
  }

  void _resolveImage() {
    _listener = null;
    _stream?.removeListener(_listener ??= ImageStreamListener((_, __) {}));
    if (widget.imageProvider == null) {
      setState(() => _hasImage = false);
      return;
    }

    final ImageStream stream = widget.imageProvider!.resolve(const ImageConfiguration());
    _listener = ImageStreamListener(
      (ImageInfo info, bool sync) {
        if (mounted) setState(() => _hasImage = true);
      },
      onError: (dynamic error, StackTrace? stackTrace) {
        if (mounted) setState(() => _hasImage = false);
      },
    );
    _stream = stream;
    stream.addListener(_listener!);
  }

  @override
  void dispose() {
    if (_listener != null) _stream?.removeListener(_listener!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: widget.radius,
      backgroundImage: (_hasImage && widget.imageProvider != null) ? widget.imageProvider : null,
      backgroundColor: Colors.blueGrey,
      child: (_hasImage || widget.imageProvider == null)
          ? null
          : Text(
              widget.initials,
              style: TextStyle(color: Colors.white, fontSize: widget.radius * 0.6),
            ),
    );
  }
}
