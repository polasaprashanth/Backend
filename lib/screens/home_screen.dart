import 'package:flutter/material.dart';
import '../models/news.dart';
import '../services/api_service.dart';
import '../services/location_service.dart';
import 'news_detail_screen.dart';
import 'submit_news_screen.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';
import 'submit_news_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<News>> _newsFuture;
  String city = "Nearby";

  @override
  void initState() {
    super.initState();
    _loadNews(); // 👈 THIS CALLS THE METHOD
  }

  // 🔥 REPLACE YOUR OLD METHOD WITH THIS
  void _loadNews() {
    setState(() {
      city = "Nearby";
      _newsFuture = ApiService.getPublicNews();
    });

    LocationService.getCityName().then((detectedCity) {
      if (detectedCity != null && mounted) {
        setState(() {
          city = detectedCity;
          _newsFuture = ApiService.getPublicNews(location: detectedCity);
        });
      }
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("News Near $city"),
      ),

      body: FutureBuilder<List<News>>(
        future: _newsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Failed to load news"));
          }



          final newsList = snapshot.data ?? [];

          newsList.sort((a, b) {
            if (a.emergency == b.emergency) return 0;
            return a.emergency ? -1 : 1;
          });


          if (newsList.isEmpty) {
            return const Center(child: Text("No news available"));
          }
          // 🔥 STEP 4: emergency first
          newsList.sort((a, b) {
            if (a.emergency == b.emergency) return 0;
            return a.emergency ? -1 : 1;
          });

          return ListView.builder(
            itemCount: newsList.length,
            itemBuilder: (context, index) {
              final news = newsList[index];
              return _newsCard(context, newsList[index]);
            },
          );
        },
      ),

        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () {
            if (!AuthService.isLoggedIn) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SubmitNewsScreen()),
              );
            }
          },
        ),

    );
  }

  Widget _newsCard(BuildContext context, News news) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => NewsDetailScreen(news: news),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.all(12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: news.emergency ? Colors.red : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (news.emergency)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                color: Colors.red,
                child: const Text(
                  "🚨 EMERGENCY ALERT",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            Image.network(
              news.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 200,
                color: Colors.grey.shade300,
                child: const Icon(Icons.image_not_supported),
              ),
            ),

            ListTile(
              title: Text(news.title),
              subtitle: Text(news.location),
              trailing: Icon(
                news.verified ? Icons.verified : Icons.warning_amber,
                color: news.verified ? Colors.green : Colors.orange,
              ),
            ),
          ],
        ),
      ),
    );
  }

}
