import 'package:flutter/material.dart';
import 'package:api/attraction_detail_screen.dart';

class AttractionsScreen extends StatefulWidget {
  const AttractionsScreen({super.key});

  @override
  State<AttractionsScreen> createState() => _AttractionsScreenState();
}

class _AttractionsScreenState extends State<AttractionsScreen> {
  final List<Map<String, dynamic>> _attractions = [
    {
      'id': 1,
      'name': 'Times Square',
      'detail': 'Times Square has become a global landmark and a symbol of New York City.',
      'coverimage': 'https://picsum.photos/id/1011/600/400',
    },
    {
      'id': 2,
      'name': 'Mount Fuji',
      'detail': 'Mount Fuji is the highest mountain in Japan, standing at about 3,776 meters.',
      'coverimage': 'https://picsum.photos/id/1015/600/400',
    },
    {
      'id': 3,
      'name': 'Big Ben',
      'detail':
          'Westminster Palace Clock Tower, most often referred to as Big Ben.',
      'coverimage': 'https://picsum.photos/id/1016/600/400',
    },
    {
      'id': 4,
      'name': 'Taj Mahal',
      'detail': 'The Taj Mahal is a burial place of ivory white marble in Agra, India.',
      'coverimage': 'https://picsum.photos/id/1018/600/400',
    },
    {
      'id': 5,
      'name': 'Wat Phra Kaew',
      'detail': 'Wat Phra Kaew is commonly known as the Temple of the Emerald Buddha in Bangkok.',
      'coverimage': 'https://picsum.photos/id/1019/600/400',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Attractions')),
      body: ListView.builder(
        itemCount: _attractions.length,
        itemBuilder: (context, index) {
          final attraction = _attractions[index];
          return ListTile(
            leading: SizedBox(
              width: MediaQuery.of(context).size.width * 0.2,
              child: Image.network(
                attraction['coverimage'],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.image_not_supported),
              ),
            ),
            title: Text(attraction['name']),
            subtitle: Text(
              attraction['detail'],
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) =>
                      AttractionDetailScreen(attraction: attraction),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
