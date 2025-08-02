import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  final Dio dio = Dio();
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  List<dynamic> orders = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchOrders();
  }

  Future<void> _fetchOrders() async {
    final token = await secureStorage.read(key: 'auth_token');

    try {
      final response = await dio.get(
        'http://192.168.1.66:3000/api/orders/mine',
        options: Options(headers: {
          'Authorization': 'Bearer $token',
        }),
      );

      setState(() {
        orders = response.data['orders'] ?? [];
        isLoading = false;
      });
    } catch (e) {
      print("Failed to fetch orders: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1B2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1B2E),
        foregroundColor: Colors.white,
        title: const Text("My Orders"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.amber))
          : orders.isEmpty
              ? const Center(
                  child: Text(
                    "No orders found.",
                    style: TextStyle(color: Colors.white70),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    final order = orders[index];
                    return Card(
                      color: const Color(0xFF1A2B3E),
                      margin: const EdgeInsets.only(bottom: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        title: Text(
                          'Order #${order['_id'].toString().substring(0, 6)}...',
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total: NPR ${order['totalAmount']}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            Text(
                              'Status: ${order['status']}',
                              style: const TextStyle(color: Colors.amber),
                            ),
                            Text(
                              'Payment: ${order['paymentMethod']}',
                              style: const TextStyle(color: Colors.white60),
                            ),
                          ],
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54),
                        onTap: () {
                          // Optional: Show order details screen
                        },
                      ),
                    );
                  },
                ),
    );
  }
}
