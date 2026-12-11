import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const List<PostData> _posts = [
    PostData(
      author: 'LeBron James',
      date: 'October 11',
      content: 'Strive for greatness every single day. Year 23 and still locked in!',
      likes: 2300,
      comments: 314,
      shares: 185,
      hasPlaceholder: true,
      imageUrl: 'https://images.unsplash.com/photo-1546519638-68e109498ffc?auto=format&fit=crop&w=800&q=80',
      profileImageUrl: '',
    ),
    PostData(
      author: 'Stephen Curry',
      date: 'November 4',
      content: 'Nothing beats late-night shooting drills before road trips.',
      likes: 1840,
      comments: 210,
      shares: 94,
      hasPlaceholder: false,
      profileImageUrl: '',
    ),
    PostData(
      author: 'Kevin Durant',
      date: 'November 12',
      content: 'Pure hoops only. Respect the craft and keep working.',
      likes: 1420,
      comments: 165,
      shares: 72,
      hasPlaceholder: true,
      imageUrl: 'https://images.unsplash.com/photo-1519861531473-9200262188bf?auto=format&fit=crop&w=800&q=80',
      profileImageUrl: '',
    ),
    PostData(
      author: 'Giannis Antetokounmpo',
      date: 'November 19',
      content: 'No shortcuts, just hard work and smoothies after practice!',
      likes: 1690,
      comments: 198,
      shares: 112,
      hasPlaceholder: false,
      profileImageUrl: '',
    ),
    PostData(
      author: 'Luka Doncic',
      date: 'November 25',
      content: 'Big team win tonight! Step-back felt automatic.',
      likes: 1580,
      comments: 176,
      shares: 88,
      hasPlaceholder: true,
      imageUrl: 'https://images.unsplash.com/photo-1504450758481-7338eba7524a?auto=format&fit=crop&w=800&q=80',
      profileImageUrl: '',
    ),
    PostData(
      author: 'Nikola Jokic',
      date: 'December 1',
      content: 'Job is done, heading home to check on the horses.',
      likes: 1950,
      comments: 243,
      shares: 140,
      hasPlaceholder: false,
      profileImageUrl: '',
    ),
    PostData(
      author: 'Jayson Tatum',
      date: 'December 6',
      content: 'Back in the lab working on footwork and midrange reads.',
      likes: 1210,
      comments: 132,
      shares: 54,
      hasPlaceholder: true,
      imageUrl: 'https://images.unsplash.com/photo-1574623452334-1e0ac2b3ccb4?auto=format&fit=crop&w=800&q=80',
      profileImageUrl: '',
    ),
    PostData(
      author: 'Anthony Edwards',
      date: 'December 11',
      content: 'Bring ya ass to the arena tonight, it is going to be a movie!',
      likes: 1760,
      comments: 229,
      shares: 131,
      hasPlaceholder: true,
      imageUrl: 'https://images.unsplash.com/photo-1515523110800-9415d13b84a8?auto=format&fit=crop&w=800&q=80',
      profileImageUrl: '',
    ),
    PostData(
      author: 'Victor Wembanyama',
      date: 'December 17',
      content: 'Defending the paint and stretching the floor. Grateful for the journey.',
      likes: 1630,
      comments: 187,
      shares: 97,
      hasPlaceholder: false,
      profileImageUrl: '',
    ),
    PostData(
      author: 'Shai Gilgeous-Alexander',
      date: 'December 22',
      content: 'Stay consistent, trust the process, and enjoy the moments.',
      likes: 1490,
      comments: 154,
      shares: 68,
      hasPlaceholder: false,
      profileImageUrl: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) => PostCard(post: _posts[index]),
    );
  }
}