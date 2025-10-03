import 'package:http/http.dart' as http;
import 'dart:convert';

Future<List<dynamic>> getPrediction(int height, int weight, int age, int gender, int trainingLevel, int days, int goals) async {
  var url = Uri.parse('http://hamdibrahem.pythonanywhere.com/predict');  // Change to your actual IP and port

  // Prepare the request body with data in JSON format
  Map data = {
    'height': height,
    'weight': weight,
    'age': age,
    'gender': gender,
    'training_level': trainingLevel,
    'days': days,
    'goals': goals
  };

  // Convert your data to a JSON string
  String body = json.encode(data);

  // Send the HTTP POST request
  var response = await http.post(
    url,
    headers: {"Content-Type": "application/json"},
    body: body,
  );

  // Check the status code for the result
  if (response.statusCode == 200) {
    // If the server did return a 200 OK response,
    // then parse the JSON.
    return json.decode(response.body)['prediction'];
  } else {
    // If the server did not return a 200 OK response,
    // then throw an exception.
    throw Exception('Failed to load prediction');
  }
}

