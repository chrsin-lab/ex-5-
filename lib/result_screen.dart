import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as Map;

    double roomCost = data['days'] * data['room'];
    double total = roomCost + data['doctor'] + data['medicine'] + data['other'];

    bool isHighBill = total > 50000;

    return Scaffold(
      appBar: AppBar(
        title: Text("Billing Result"),
        backgroundColor: Colors.purple,
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _display("Patient Name", data['name']),
            _display("Patient ID", data['id']),
            _display("Room Cost", roomCost.toString()),
            _display("Doctor Fees", data['doctor'].toString()),
            _display("Medicine Charges", data['medicine'].toString()),
            _display("Other Charges", data['other'].toString()),
            _display("Total Bill", total.toString()),

            SizedBox(height: 20),

            Text(
              isHighBill
                  ? "High Medical Bill - Please check with insurance!"
                  : "Bill calculated successfully.",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isHighBill ? Colors.red : Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _display(String title, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Text(
        "$title: ₹$value",
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}
