// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
//
// class HomeScreen1 extends StatefulWidget {
//   const HomeScreen1({super.key});
//
//   @override
//   State<HomeScreen1> createState() => _HomeScreen1State();
// }
//
// class _HomeScreen1State extends State<HomeScreen1> {
//   List<dynamic> data = [];
//   bool loading = true;
//   Timer? timer;
//
//   final String sheetUrl =
//       "https://script.google.com/macros/s/AKfycbxOJ910yDo21HlGbfwFYo93icjOLWgG2qBYLFlnD84qS0Ho4E2QeJbKDQZYplgQbmpn/exec"; // Apps Script URL
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//
//     // Automatic reload every 30 seconds
//     timer = Timer.periodic(const Duration(seconds: 30), (_) {
//       fetchData();
//     });
//   }
//
//   @override
//   void dispose() {
//     timer?.cancel();
//     super.dispose();
//   }
//
//   Future<void> fetchData() async {
//     try {
//       final response = await http.get(Uri.parse(sheetUrl));
//       if (response.statusCode == 200) {
//         final List<dynamic> jsonData = jsonDecode(response.body);
//         setState(() {
//           data = jsonData;
//           loading = false;
//         });
//       } else {
//         print("Error fetching data: ${response.statusCode}");
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   Future<void> refreshData() async {
//     await fetchData();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Super Mario List"),
//         centerTitle: true,
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : RefreshIndicator(
//         onRefresh: refreshData,
//         child: ListView.builder(
//           itemCount: data.length,
//           itemBuilder: (context, index) {
//             final item = data[index];
//             return Card(
//               margin: const EdgeInsets.all(8),
//               child: ListTile(
//                 title: Text(item["Name"] ?? ""),
//                 subtitle: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Purpose: ${item["Purpose"] ?? ""}"),
//                     Text("Enemy: ${item["Enemy"] ?? ""}"),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

///
///
///
///
///
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
//
// class HomeScreen1 extends StatefulWidget {
//   const HomeScreen1({super.key});
//
//   @override
//   State<HomeScreen1> createState() => _HomeScreen1State();
// }
//
// class _HomeScreen1State extends State<HomeScreen1> {
//   List<dynamic> data = [];
//   bool loading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//   }
//
//   Future<void> fetchData() async {
//     final url =
//         "https://script.google.com/macros/s/AKfycbxOJ910yDo21HlGbfwFYo93icjOLWgG2qBYLFlnD84qS0Ho4E2QeJbKDQZYplgQbmpn/exec"; // Apps Script URL
//     try {
//       final response = await http.get(Uri.parse(url));
//       if (response.statusCode == 200) {
//         final List<dynamic> jsonData = jsonDecode(response.body);
//         setState(() {
//           data = jsonData;
//           loading = false;
//         });
//       } else {
//         print("Error fetching data: ${response.statusCode}");
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Super Mario List"),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: () {
//               setState(() {
//                 loading = true;
//               });
//               fetchData();
//             },
//           )
//         ],
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//         itemCount: data.length,
//         itemBuilder: (context, index) {
//           final item = data[index];
//           // Enemy true/false ko thumb icon me convert
//           final isEnemy = item["Enemy"]?.toString().toLowerCase() == "true";
//
//           return Card(
//             margin: const EdgeInsets.all(8),
//             child: ListTile(
//               leading: item["Image"] != null && item["Image"] != ""
//                   ? Image.network(
//                 item["Image"],
//                 width: 50,
//                 height: 50,
//                 fit: BoxFit.cover,
//               )
//                   : const Icon(Icons.image),
//               title: Text(item["Name"] ?? ""),
//               subtitle: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Purpose: ${item["Purpose"] ?? ""}"),
//                 ],
//               ),
//               trailing: Icon(
//                 isEnemy ? Icons.thumb_down : Icons.thumb_up,
//                 color: isEnemy ? Colors.red : Colors.green,
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
///
///
///
///
///
///
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main(){
  runApp(const myapp());
}
class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen1(),
    );
  }
}

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  List<dynamic> data = [];
  bool loading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final url = "https://script.google.com/macros/s/AKfycbxOJ910yDo21HlGbfwFYo93icjOLWgG2qBYLFlnD84qS0Ho4E2QeJbKDQZYplgQbmpn/exec";

    try {
      final response = await http.get(
        Uri.parse(url),
      ).timeout(Duration(seconds: 15));

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);

        if (responseData is List) {
          setState(() {
            data = responseData;
            loading = false;
            errorMessage = '';
          });
        } else {
          throw FormatException('Invalid data format');
        }
      } else {
        throw HttpException('Failed to load data');
      }
    } catch (e) {
      setState(() {
        loading = false;
        errorMessage = 'Unable to load data. Please check your connection.';
      });
    }
  }

  Widget _buildListItem(dynamic item, int index) {
    final name = item["Name"]?.toString() ?? "Unknown";
    final purpose = item["Purpose"]?.toString() ?? "No purpose specified";
    final imageUrl = item["Image"]?.toString();
    final isEnemy = item["Enemy"]?.toString().toLowerCase() == "true";

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: isEnemy ? Colors.red[50] : Colors.green[50],
          ),
          child: imageUrl != null && imageUrl.isNotEmpty
              ? ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Icon(
                    isEnemy ? Icons.warning : Icons.face,
                    color: isEnemy ? Colors.red : Colors.green,
                    size: 28,
                  ),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                );
              },
            ),
          )
              : Center(
            child: Icon(
              isEnemy ? Icons.warning : Icons.face,
              color: isEnemy ? Colors.red : Colors.green,
              size: 28,
            ),
          ),
        ),
        title: Text(
          name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.grey[800],
          ),
        ),
        subtitle: Padding(
          padding: EdgeInsets.only(top: 4),
          child: Text(
            purpose,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
        ),
        trailing: Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: isEnemy ? Colors.red[50] : Colors.green[50],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isEnemy ? Colors.red : Colors.green,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isEnemy ? Icons.thumb_down : Icons.thumb_up,
                color: isEnemy ? Colors.red : Colors.green,
                size: 18,
              ),
              SizedBox(width: 4),
              Text(
                isEnemy ? 'Enemy' : 'Friend',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isEnemy ? Colors.red : Colors.green,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.red[50],
              shape: BoxShape.circle,
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    Icons.sports_esports,
                    size: 40,
                    color: Colors.red,
                  ),
                ),
                Positioned.fill(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                    strokeWidth: 3,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Text(
            "Loading Super Mario World...",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Fetching characters data",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.orange[50],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline,
                size: 50,
                color: Colors.orange,
              ),
            ),
            SizedBox(height: 24),
            Text(
              "Connection Issue",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            SizedBox(height: 12),
            Text(
              errorMessage,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  loading = true;
                  errorMessage = '';
                });
                fetchData();
              },
              icon: Icon(Icons.refresh),
              label: Text("Try Again"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.search_off,
              size: 60,
              color: Colors.grey[400],
            ),
          ),
          SizedBox(height: 24),
          Text(
            "No Characters Found",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Check your data source or try again later",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessState() {
    return Column(
      children: [
        // Header with stats
        Container(
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.red[400]!, Colors.red[600]!],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.red.withOpacity(0.3),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.sports_esports,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Super Mario World",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "${data.length} characters loaded",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Quick stats
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              _buildStatCard(
                "Friends",
                data.where((item) => item["Enemy"]?.toString().toLowerCase() != "true").length,
                Colors.green,
                Icons.thumb_up,
              ),
              SizedBox(width: 12),
              _buildStatCard(
                "Enemies",
                data.where((item) => item["Enemy"]?.toString().toLowerCase() == "true").length,
                Colors.red,
                Icons.thumb_down,
              ),
            ],
          ),
        ),

        SizedBox(height: 16),

        // List header
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Text(
                "All Characters",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              Spacer(),
              Text(
                "Total: ${data.length}",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 8),

        // Characters list
        Expanded(
          child: ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) => _buildListItem(data[index], index),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, int count, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 18, color: color),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  count.toString(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          "Mario Characters",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          // Only refresh button in app bar - floating button removed
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                loading = true;
                errorMessage = '';
              });
              fetchData();
            },
            tooltip: "Refresh Data",
          ),
        ],
      ),
      body: loading
          ? _buildLoadingState()
          : errorMessage.isNotEmpty
          ? _buildErrorState()
          : data.isEmpty
          ? _buildEmptyState()
          : _buildSuccessState(),
    );
  }
}