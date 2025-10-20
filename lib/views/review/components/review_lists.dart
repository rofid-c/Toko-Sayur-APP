import 'package:flutter/material.dart';
import 'review_tile.dart';

class ReviewLists extends StatelessWidget {
  const ReviewLists({super.key});

  final List<Map<String, dynamic>> reviews = const [
    {
      'userName': 'Kang Ujang Goni',
      'starsGiven': 4,
      'time': '12 Days Ago',
      'isFavourite': true,
      'totalLikes': 24,
      'review':
          'Gacor pisan kang, Pesanan pak serepet cepet sampai 4 jempol pokonamah',
      'userPicture': 'assets/images/pp2.jpg',
    },
    {
      'userName': 'Bu RT',
      'starsGiven': 5,
      'time': '3 Days Ago',
      'isFavourite': false,
      'totalLikes': 42,
      'review': 'WiWok detok not onle tok the tok, hiduppp brokoli.',
      'userPicture': 'assets/images/pp3.jpg',
    },
    {
      'userName': 'Adiknya Adit',
      'starsGiven': 3,
      'time': '1 Week Ago',
      'isFavourite': true,
      'totalLikes': 18,
      'review': 'Wong Baguss, sayurne apik.',
      'userPicture': 'assets/images/pp4.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemBuilder: (context, index) {
          final review = reviews[index];
          return ReviewTile(
            userName: review['userName'],
            starsGiven: review['starsGiven'],
            time: review['time'],
            isFavourite: review['isFavourite'],
            totalLikes: review['totalLikes'],
            review: review['review'],
            userPicture: review['userPicture'],
          );
        },
        itemCount: reviews.length,
        separatorBuilder: (context, index) => const Divider(
          thickness: 0.1,
          height: 0,
        ),
      ),
    );
  }
}
