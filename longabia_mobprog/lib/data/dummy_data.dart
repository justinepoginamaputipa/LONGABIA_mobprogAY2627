import '../constants.dart';

// Sample data for the newsfeed, notifications and profile.
// The screens build their lists from these, so adding or removing an entry
// here is all it takes to change what is shown.

class Post {
  const Post({
    required this.userName,
    required this.postContent,
    required this.daysAgo,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.imageUrl,
  });

  final String userName;
  final String postContent;
  final int daysAgo; // used to compute the post date
  final int numOfLikes;
  final int numOfComments;
  // asset path or network URL; null = no image, '' = placeholder fallback
  final String? imageUrl;

  DateTime get date => DateTime.now().subtract(Duration(days: daysAgo));
}

class AppNotification {
  const AppNotification({
    required this.name,
    required this.post,
    required this.description,
    required this.time,
  });

  final String name;
  final String post;
  final String description;
  final String time;
}

const List<String> _months = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

// Turns a DateTime into "Today", "Yesterday" or "November 27"
String formatPostDate(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(date.year, date.month, date.day);
  final diff = today.difference(day).inDays;
  if (diff == 0) return 'Today';
  if (diff == 1) return 'Yesterday';
  final text = '${_months[date.month - 1]} ${date.day}';
  return date.year == now.year ? text : '$text, ${date.year}';
}

const String _tung = 'assets/images/Full_image_of_Tung_Tung_Tung_Sahur.png';

// Profile pictures, in one place. Asset paths and network URLs both work,
// and an empty value falls back to the person's initials.
const Map<String, String> avatars = {
  MY_NAME: MY_PROFILE_PHOTO, // asset
  'Ryan Acoba': 'assets/images/mogger_ryan.jpg', // asset
  'Franklin Lorenzo': 'assets/images/frank_billiard.jpg', // asset
  'NU CCIT': 'assets/images/NUCCITLogo_Black.png', // asset
  'Angela Cruz': 'https://picsum.photos/id/64/200/200', // network
  'Carlo Reyes': 'https://picsum.photos/id/91/200/200', // network
  'Ian Ramores': 'https://i.imgur.com/7GWmCo0.jpeg', // network
  'Lara Villanueva': 'https://picsum.photos/id/1027/200/200', // network
  'Bea Mendoza': '', // empty -> initials
  'Kevin Tan': '', // empty -> initials
};

// Returns the person's picture, or '' when there is none
String avatarOf(String name) => avatars[name] ?? '';

// 10 posts
const List<Post> posts = [
  Post(
    userName: MY_NAME,
    postContent: 'Kamusta mga troooopaaaaaaaaaaaa',
    daysAgo: 0,
    numOfLikes: 100,
    numOfComments: 12,
  ),
  Post(
    userName: 'Ryan Acoba',
    postContent:
        'Kicking off the holiday season with my 100million morning trade!',
    daysAgo: 1,
    numOfLikes: 200,
    numOfComments: 42,
    imageUrl: 'assets/images/trading_sesh.jpg',
  ),
  Post(
    userName: 'Franklin Lorenzo',
    postContent: 'Finally done with our Mobile Programming Lab! 📱😂',
    daysAgo: 2,
    numOfLikes: 58,
    numOfComments: 7,
    imageUrl: 'assets/images/frank_billiard.jpg',
  ),
  Post(
    userName: 'NU CCIT',
    postContent:
        'Reminder: Midterm exams start next week. Good luck, Nationalians!',
    daysAgo: 3,
    numOfLikes: 340,
    numOfComments: 25,
    imageUrl: 'assets/images/NUCCITLogo_Black.png',
  ),
  Post(
    userName: 'Carlo Reyes',
    postContent: 'Anyone up for ML later tonight?',
    daysAgo: 4,
    numOfLikes: 15,
    numOfComments: 30,
  ),
  Post(
    userName: 'Angela Cruz',
    postContent: 'Look at this owl I saw on campus today 🦉',
    daysAgo: 6,
    numOfLikes: 412,
    numOfComments: 54,
    imageUrl: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg', // network
  ),
  Post(
    userName: MY_NAME,
    postContent: 'Tung tung tung sahur!!!',
    daysAgo: 8,
    numOfLikes: 77,
    numOfComments: 9,
    imageUrl: _tung,
  ),
  Post(
    userName: 'Ian Ramores',
    postContent: 'Coffee + Flutter = productive Sunday ☕',
    daysAgo: 10,
    numOfLikes: 33,
    numOfComments: 4,
    imageUrl: 'assets/images/coffee_coding.png',
  ),
  Post(
    userName: 'Ryan Acoba',
    postContent: 'Lost it all. Back to paper trading 😭',
    daysAgo: 13,
    numOfLikes: 999,
    numOfComments: 150,
  ),
  Post(
    userName: 'Bea Mendoza',
    postContent: 'Throwback to our org general assembly!',
    daysAgo: 20,
    numOfLikes: 120,
    numOfComments: 18,
    imageUrl: '', // empty -> placeholder fallback
  ),
];

// 20 notifications
const List<AppNotification> notifications = [
  AppNotification(
    name: 'Ryan Acoba',
    post: 'Reacted to your post',
    description: '"Kamusta mga troooopaaaa"',
    time: '2m',
  ),
  AppNotification(
    name: 'Franklin Lorenzo',
    post: 'Commented on your post',
    description: 'Hahaha kamusta din!',
    time: '10m',
  ),
  AppNotification(
    name: 'NU CCIT',
    post: 'Shared a new announcement',
    description: 'Midterm exams start next week.',
    time: '25m',
  ),
  AppNotification(
    name: 'Carlo Reyes',
    post: 'Sent you a friend request',
    description: 'You have 3 mutual friends.',
    time: '1h',
  ),
  AppNotification(
    name: 'Angela Cruz',
    post: 'Tagged you in a photo',
    description: 'Look at this owl I saw on campus today',
    time: '1h',
  ),
  AppNotification(
    name: 'Ian Ramores',
    post: 'Mentioned you in a comment',
    description: '@Justine tara kape',
    time: '2h',
  ),
  AppNotification(
    name: 'Bea Mendoza',
    post: 'Invited you to an event',
    description: 'Org General Assembly - Friday 3PM',
    time: '3h',
  ),
  AppNotification(
    name: 'Ryan Acoba',
    post: 'Went live',
    description: 'Morning trading session',
    time: '4h',
  ),
  AppNotification(
    name: 'Franklin Lorenzo',
    post: 'Reacted to your comment',
    description: 'Loved: "nice one!"',
    time: '5h',
  ),
  AppNotification(
    name: 'Kevin Tan',
    post: 'Posted in INF-247',
    description: 'Who has the Lab Act 2A file?',
    time: '6h',
  ),
  AppNotification(
    name: 'Angela Cruz',
    post: 'Updated her profile picture',
    description: 'Say hi to Angela!',
    time: '8h',
  ),
  AppNotification(
    name: 'NU CCIT',
    post: 'Posted a new photo',
    description: 'Welcome back, Nationalians!',
    time: '10h',
  ),
  AppNotification(
    name: 'Carlo Reyes',
    post: 'Commented on your photo',
    description: 'Grabe ang pogi',
    time: '12h',
  ),
  AppNotification(
    name: 'Lara Villanueva',
    post: 'Accepted your friend request',
    description: 'You are now friends.',
    time: '1d',
  ),
  AppNotification(
    name: 'Ian Ramores',
    post: 'Shared your post',
    description: '"Tung tung tung sahur!!!"',
    time: '1d',
  ),
  AppNotification(
    name: 'Bea Mendoza',
    post: 'Has a birthday today',
    description: 'Wish her a happy birthday!',
    time: '2d',
  ),
  AppNotification(
    name: 'Kevin Tan',
    post: 'Reacted to your post',
    description: 'Haha on "Tung tung tung sahur!!!"',
    time: '2d',
  ),
  AppNotification(
    name: 'Ryan Acoba',
    post: 'Commented on your post',
    description: 'Bro buy the dip',
    time: '3d',
  ),
  AppNotification(
    name: 'Lara Villanueva',
    post: 'Liked your page',
    description: 'Tropahan Official',
    time: '4d',
  ),
  AppNotification(
    name: 'Franklin Lorenzo',
    post: 'Sent you a message',
    description: 'Pa-send ng notes pls',
    time: '5d',
  ),
];

// Profile counts (Enhancement 2)
const int myFollowers = 1000;
const int myFollowing = 1000;

// 1000 -> "1K", 1284 -> "1.3K", 1500000 -> "1.5M"
String formatCount(int n) {
  String short(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
  if (n >= 1000000) return '${short(n / 1000000)}M';
  if (n >= 1000) return '${short(n / 1000)}K';
  return '$n';
}

// Photos tab (Enhancement 5): asset and network pictures mixed
const List<String> myPhotos = [
  'assets/images/profile.jpg',
  'assets/images/background.jpg',
  'assets/images/justine_mog.jpg',
  'assets/images/billiards.jpg',
  'assets/images/coffee.jpg',
  'assets/images/potcor_fries.jpg',
  'assets/images/flowers.jpg',
  'assets/images/1x1.jpg',
  'assets/images/nu_building.jpg',
  'assets/images/coffee_coding.png',
  'assets/images/frank_billiard.jpg',
  _tung,
  'https://picsum.photos/id/1018/400/400', // network
  'https://picsum.photos/id/237/400/400', // network
  '', // empty -> fallback tile
];
