
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class FatiguePrediction extends StatefulWidget {
  const FatiguePrediction({super.key});

  @override
  State<FatiguePrediction> createState() =>
      _FatiguePredictionState();
}

class _FatiguePredictionState
    extends State<FatiguePrediction> {

  bool loading = false;

  String result = '';
  String message = '';

  double probability = 0;
  double avgSleep = 0;
  double screenTime = 0;

  Future<void> generatePrediction() async {

    setState(() {
      loading = true;
      result = '';
      message = '';
    });

    try {

      SharedPreferences sh =
      await SharedPreferences.getInstance();

      String ip = sh.getString('ip') ?? '';
      String uid = sh.getString('uid') ?? '';

      if (ip.isEmpty || uid.isEmpty) {
        throw Exception('User ID or server IP is missing');
      }

      var response = await http.post(
        Uri.parse('$ip/generate_fatigue_prediction'),

        body: {
          'uid': uid,
        },
      );

      var decoded = jsonDecode(response.body);

      if (decoded['status'] == 'ok') {

        setState(() {

          result = decoded['result'];

          probability =
              (decoded['probability'] as num).toDouble();

          avgSleep =
              (decoded['avg_sleep'] as num).toDouble();

          screenTime =
              (decoded['screen_time'] as num).toDouble();

        });

      } else {

        setState(() {
          message = decoded['message'] ?? 'Prediction failed';
        });

      }

    } catch (e) {

      setState(() {
        message = 'Error: $e';
      });

    }

    if (mounted) {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Sleep Analysis'),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const Icon(
              Icons.health_and_safety,
              size: 75,
              color: Colors.green,
            ),

            const SizedBox(height: 20),

            const Text(
              'Daytime Sleepiness Prediction',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Analyse your saved sleep and activity details.',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 25),

            ElevatedButton(

              onPressed:
              loading ? null : generatePrediction,

              child: loading
                  ? const CircularProgressIndicator()
                  : const Text('Generate Prediction'),

            ),

            const SizedBox(height: 25),

            if (result.isNotEmpty) ...[

              const Text(
                'Prediction Result',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Card(

                child: Padding(

                  padding: const EdgeInsets.all(20),

                  child: Column(

                    children: [

                      Text(
                        result,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        'Model estimated probability: '
                            '${probability.toStringAsFixed(2)}%',
                      ),

                      Text(
                        'Average Sleep: $avgSleep hours',
                      ),

                      Text(
                        'Average Screen Time: $screenTime hours',
                      ),

                    ],

                  ),

                ),

              ),

              const Text(
                'Experimental prediction only. '
                    'This is not a medical diagnosis.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),

            ],

            if (message.isNotEmpty)

              Text(
                message,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 15,
                ),
                textAlign: TextAlign.center,
              ),

          ],

        ),

      ),

    );

  }
}
