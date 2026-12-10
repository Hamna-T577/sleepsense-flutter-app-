
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ViewAiFatigueReports extends StatefulWidget {
  const ViewAiFatigueReports({super.key});

  @override
  State<ViewAiFatigueReports> createState() =>
      _ViewAiFatigueReportsState();
}

class _ViewAiFatigueReportsState
    extends State<ViewAiFatigueReports> {

  late Future<List<dynamic>> reports;

  bool generating = false;

  @override
  void initState() {
    super.initState();
    reports = getReports();
  }

  // View previous reports
  Future<List<dynamic>> getReports() async {

    SharedPreferences sh =
    await SharedPreferences.getInstance();

    String ip = sh.getString('ip') ?? '';
    String uid = sh.getString('uid') ?? '';

    var response = await http.post(
      Uri.parse('$ip/view_ai_fatigue_reports'),
      body: {'uid': uid},
    );

    if (response.statusCode != 200) {
      throw Exception('Unable to connect to server');
    }

    var decoded = jsonDecode(response.body);

    if (decoded['status'] == 'ok') {
      return decoded['message'];
    }

    throw Exception('Unable to load reports');
  }

  // Generate new prediction
  Future<void> generatePrediction() async {

    setState(() {
      generating = true;
    });

    try {

      SharedPreferences sh =
      await SharedPreferences.getInstance();

      String ip = sh.getString('ip') ?? '';
      String uid = sh.getString('uid') ?? '';

      var response = await http.post(
        Uri.parse('$ip/generate_fatigue_prediction'),
        body: {'uid': uid},
      );

      var decoded = jsonDecode(response.body);

      if (decoded['status'] == 'ok') {

        setState(() {
          reports = getReports();
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('AI report generated successfully'),
          ),
        );

      } else {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              decoded['message'] ?? 'Prediction failed',
            ),
          ),
        );

      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );

    }

    if (mounted) {
      setState(() {
        generating = false;
      });
    }
  }

  // Attention level color
  Color getAttentionColor(String level) {

    if (level == 'Safety Warning' ||
        level == 'Consult Doctor') {
      return Colors.red;
    }

    if (level == 'Needs Attention') {
      return Colors.orange;
    }

    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('My AI Fatigue Reports'),
      ),

      body: Column(

        children: [

          Padding(
            padding: const EdgeInsets.all(12),

            child: SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(

                onPressed:
                generating ? null : generatePrediction,

                icon: generating
                    ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                )
                    : const Icon(Icons.psychology),

                label: Text(
                  generating
                      ? 'Generating Prediction...'
                      : 'Generate New Prediction',
                ),

              ),
            ),
          ),

          Expanded(

            child: FutureBuilder<List<dynamic>>(

              future: reports,

              builder: (context, snapshot) {

                if (snapshot.connectionState ==
                    ConnectionState.waiting) {

                  return const Center(
                    child: CircularProgressIndicator(),
                  );

                }

                if (snapshot.hasError) {

                  return Center(
                    child: Text(
                      'Error: ${snapshot.error}',
                    ),
                  );

                }

                if (!snapshot.hasData ||
                    snapshot.data!.isEmpty) {

                  return const Center(
                    child: Text(
                      'No AI fatigue reports available yet.',
                    ),
                  );

                }

                var data = snapshot.data!;

                return RefreshIndicator(

                  onRefresh: () async {

                    final newReports = getReports();

                    setState(() {
                      reports = newReports;
                    });

                    await newReports;

                  },

                  child: ListView.builder(

                    padding: const EdgeInsets.all(10),

                    itemCount: data.length,

                    itemBuilder: (context, index) {

                      var i = data[index];

                      String level =
                      i['fatigue_level'].toString();

                      String attention =
                          i['attention_level']?.toString()
                              ?? 'Not available';

                      List<dynamic> recommendations =
                          i['recommendations'] ?? [];

                      return Card(

                        elevation: 3,

                        margin: const EdgeInsets.symmetric(
                          vertical: 8,
                        ),

                        child: Padding(

                          padding: const EdgeInsets.all(16),

                          child: Column(

                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                              Text(
                                'Prediction Date: '
                                    '${i['prediction_date']}',

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                              ),

                              const Divider(),

                              Text(
                                'Prediction: $level',

                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: level ==
                                      'Daytime Sleepiness'
                                      ? Colors.orange
                                      : Colors.green,
                                ),
                              ),

                              const SizedBox(height: 12),

                              Text(
                                'Estimated probability of '
                                    'daytime sleepiness: '
                                    '${i['fatigue_score']}%',
                              ),

                              Text(
                                'Average Sleep: '
                                    '${i['avg_sleep']} hours',
                              ),

                              Text(
                                'Screen Time: '
                                    '${i['screen_time'] ?? 'N/A'} hours',
                              ),

                              Text(
                                'Physical Activity: '
                                    '${i['physical_activity'] ?? 'N/A'} hours',
                              ),

                              Text(
                                'Daily Routine: '
                                    '${i['daily_routine'] ?? 'N/A'}',
                              ),

                              Text(
                                'Analysis Period: '
                                    '${i['start_date']} to '
                                    '${i['end_date']}',
                              ),

                              const SizedBox(height: 15),

                              const Text(
                                'Attention Level',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Container(
                                padding: const EdgeInsets.all(10),

                                decoration: BoxDecoration(
                                  color: getAttentionColor(
                                    attention,
                                  ).withOpacity(0.12),

                                  borderRadius:
                                  BorderRadius.circular(8),
                                ),

                                child: Text(
                                  attention,

                                  style: TextStyle(
                                    color: getAttentionColor(
                                      attention,
                                    ),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 15),

                              const Text(
                                'Personalized Recommendations',

                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                              ),

                              const SizedBox(height: 8),

                              if (recommendations.isEmpty)

                                const Text(
                                  'No recommendations available '
                                      'for this report.',
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                )

                              else

                                ...recommendations.map(
                                      (recommendation) {

                                    return Padding(

                                      padding:
                                      const EdgeInsets.only(
                                        bottom: 10,
                                      ),

                                      child: Row(

                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                        children: [

                                          const Icon(
                                            Icons.lightbulb,
                                            color: Colors.orange,
                                          ),

                                          const SizedBox(width: 8),

                                          Expanded(
                                            child: Text(
                                              recommendation.toString(),
                                            ),
                                          ),

                                        ],

                                      ),

                                    );

                                  },
                                ),

                              const Divider(),

                              const Text(
                                'This is an experimental AI '
                                    'prediction and not a medical '
                                    'diagnosis.',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),

                            ],

                          ),

                        ),

                      );

                    },

                  ),

                );

              },

            ),

          ),

        ],

      ),

    );

  }
}
