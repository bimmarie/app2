import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'profile_screen.dart';
import '../constant/app_constant.dart';

// ✅ Message status enum
enum MessageStatus { pending, sent, opened }

// ✅ Notification model
class NotificationItem {
  final String senderName;
  final String profilePicAssetPath;
  final String timeAgo;
  MessageStatus status;

  NotificationItem({
    required this.senderName,
    required this.profilePicAssetPath,
    required this.timeAgo,
    this.status = MessageStatus.pending,
  });
}

// ✅ Chat Message model
class ChatMessage {
  final String text;
  final bool isSender;
  final String? profilePic;

  ChatMessage({
    required this.text,
    required this.isSender,
    this.profilePic,
  });
}

// ✅ System Notification model
class SystemNotification {
  final String text;

  SystemNotification(this.text);
}

// ✅ Suggestion model
class SuggestionUser {
  final String name;
  final String joinedDate;

  SuggestionUser({
    required this.name,
    required this.joinedDate,
  });
}

// ✅ HomeScreen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _pageIndex = 0;

  final List<NotificationItem> notifications = [
    NotificationItem(
      senderName: 'John Doe',
      profilePicAssetPath: 'assets/images/JohnDoe.jpg',
      timeAgo: '5 minutes ago',
      status: MessageStatus.sent,
    ),
    NotificationItem(
      senderName: 'Jane Smith',
      profilePicAssetPath: 'assets/images/JaneS.jpg',
      timeAgo: '15 minutes ago',
      status: MessageStatus.pending,
    ),
    NotificationItem(
      senderName: 'Sarah Lee',
      profilePicAssetPath: 'assets/images/Sarah.jpg',
      timeAgo: '2 hours ago',
      status: MessageStatus.opened,
    ),
  ];

  final List<SuggestionUser> suggestions = [
    SuggestionUser(name: "Michael Brown", joinedDate: "Joined Feb 13 2012"),
    SuggestionUser(name: "Emily Clark", joinedDate: "Joined Jun 21 2018"),
    SuggestionUser(name: "Chris Evans", joinedDate: "Joined Dec 5 2020"),
  ];

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      Scaffold(
        appBar: AppBar(
          title: const Text('Chats'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: _showLogoutDialog,
            ),
          ],
        ),
        body: ListView(
          children: [
            if (notifications.isEmpty)
              const Center(
                  child: Padding(
                padding: EdgeInsets.all(20),
                child: Text('No chats yet'),
              ))
            else
              ...notifications.map((notification) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(notification.profilePicAssetPath),
                  ),
                  title: Text(notification.senderName),
                  subtitle: _buildStatusSubtitle(notification),
                  trailing: Text(notification.timeAgo),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatScreen(
                          senderName: notification.senderName,
                          profilePic: notification.profilePicAssetPath,
                          status: notification.status,
                          onChatOpened: () {
                            setState(() {
                              notification.status = MessageStatus.opened;
                            });
                          },
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            const Divider(thickness: 1),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Suggestions", style: headingTextStyle),
            ),
            ...suggestions.map((s) {
              return ListTile(
                leading: const CircleAvatar(
                  backgroundImage:
                      AssetImage("assets/images/anonymous.png"), // anonymous PFP
                ),
                title: Text(s.name),
                trailing: ElevatedButton(
                  onPressed: () => _showSuggestionPopup(s),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color.fromARGB(255, 255, 242, 63), // your yellow
                  ),
                  child: const Text("Add"),
                ),
              );
            }).toList(),
          ],
        ),
      ),
      Center(child: Text('Search Page', style: headingTextStyle)),
      Center(child: Text('Notifications Page', style: headingTextStyle)),
      ProfileScreen(),
    ];
  }

  // ✅ Logout Confirmation
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Cancel
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              Navigator.pop(context); // Close dialog
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Logged out successfully")),
              );
            },
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }

  // ✅ Suggestion Popup with account details
  void _showSuggestionPopup(SuggestionUser user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const CircleAvatar(
              backgroundImage: AssetImage("assets/images/anonymous.png"),
              radius: 24,
            ),
            const SizedBox(width: 10),
            Text(user.name),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(user.joinedDate),
            const SizedBox(height: 10),
            const Text(
              "Add this person?",
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center, // Center the button
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 255, 242, 63),
            ),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("${user.name} added!")),
              );
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusSubtitle(NotificationItem item) {
    switch (item.status) {
      case MessageStatus.pending:
        return Row(
          children: const [
            Icon(Icons.access_time, size: 16, color: Colors.grey),
            SizedBox(width: 4),
            Text('2 Pendings',
                style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        );
      case MessageStatus.sent:
        return Row(
          children: const [
            Icon(Icons.check_circle, size: 16, color: Colors.grey),
            SizedBox(width: 4),
            Text("Delivered",
                style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        );
      case MessageStatus.opened:
        return Row(
          children: const [
            Icon(Icons.remove_red_eye, size: 16, color: Colors.grey),
            SizedBox(width: 4),
            Text("Opened", style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      body: _pages[_pageIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: const Color.fromARGB(255, 255, 242, 63),
        items: const [
          Icon(Icons.home, color: Colors.black, size: 30),
          Icon(Icons.search, color: Colors.black, size: 30),
          Icon(Icons.notifications, color: Colors.black, size: 30),
          Icon(Icons.person, color: Colors.black, size: 30),
        ],
        onTap: (index) {
          setState(() {
            _pageIndex = index;
          });
        },
      ),
    );
  }
}

// ✅ ChatScreen
class ChatScreen extends StatefulWidget {
  final String senderName;
  final String profilePic;
  final MessageStatus status;
  final VoidCallback onChatOpened;

  const ChatScreen({
    super.key,
    required this.senderName,
    required this.profilePic,
    required this.status,
    required this.onChatOpened,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<dynamic> _messages = []; // ChatMessage or SystemNotification
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onChatOpened();
    });

    switch (widget.status) {
      case MessageStatus.opened:
        _messages.clear();
        break;
      case MessageStatus.pending:
        _messages.addAll([
          ChatMessage(text: "[Snap is still loading...]", isSender: true),
          ChatMessage(text: "[Snap is still loading...]", isSender: true),
        ]);
        break;
      case MessageStatus.sent:
        _messages.addAll([
          ChatMessage(text: "📸 Sent a snap!", isSender: true),
          SystemNotification("YOU TOOK A SCREENSHOT OF CHAT!"),
        ]);
        break;
    }
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(
        text: _controller.text.trim(),
        isSender: true,
      ));
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.senderName)),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? const Center(
                    child: Text(
                      "No messages yet.",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final msg = _messages[index];

                      if (msg is SystemNotification) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                msg.text,
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.black54),
                              ),
                            ),
                          ),
                        );
                      }

                      // ✅ Pending snap bubble (with arrow icon)
                      if (msg.isSender &&
                          msg.text == "[Snap is still loading...]") {
                        return Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade400),
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.white,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.play_arrow,
                                    color: Colors.grey, size: 18),
                                SizedBox(width: 6),
                                Text(
                                  "Pending",
                                  style: TextStyle(
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      final alignment = msg.isSender
                          ? Alignment.centerRight
                          : Alignment.centerLeft;

                      return Align(
                        alignment: alignment,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (!msg.isSender && msg.profilePic != null)
                              CircleAvatar(
                                backgroundImage: AssetImage(msg.profilePic!),
                                radius: 16,
                              ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              decoration: BoxDecoration(
                                color: msg.isSender
                                    ? const Color.fromARGB(255, 255, 242, 63)
                                    : Colors.grey[300],
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(msg.text),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          // ✅ Input Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Send a chat ..",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.blue),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
