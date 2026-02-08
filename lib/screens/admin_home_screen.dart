import 'package:flutter/material.dart';
import '../models/news.dart';
import '../services/admin_api_service.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  late Future<List<News>> _pendingFuture;

  @override
  void initState() {
    super.initState();
    _loadPending();
  }

  void _loadPending() {
    _pendingFuture = AdminApiService.getPendingNews();
  }

  Future<void> _approve(String id) async {
    await AdminApiService.approveNews(id);
    setState(_loadPending);
  }

  Future<void> _reject(String id) async {
    await AdminApiService.rejectNews(id);
    setState(_loadPending);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pending News")),
      body: FutureBuilder<List<News>>(
        future: _pendingFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Failed to load pending news"));
          }

          final list = snapshot.data ?? [];

          if (list.isEmpty) {
            return const Center(child: Text("No pending news"));
          }

          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              final news = list[index];
              return Card(
                margin: const EdgeInsets.all(12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(news.title,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(news.description),
                      const SizedBox(height: 6),
                      Text("📍 ${news.location}"),
                      Text("👤 ${news.email}"),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          ElevatedButton(
                            onPressed: () => _approve(news.id),
                            child: const Text("Approve"),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red),
                            onPressed: () => _reject(news.id),
                            child: const Text("Reject"),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
