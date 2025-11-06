import 'package:flutter/material.dart';

class InputScreen extends StatefulWidget {
  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final idController = TextEditingController();
  final daysController = TextEditingController();
  final roomController = TextEditingController();
  final doctorController = TextEditingController();
  final medicineController = TextEditingController();
  final otherController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Patient Billing System"),
        backgroundColor: Colors.purple,
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildTextField(nameController, "Patient Name"),
                _buildTextField(idController, "Patient ID"),
                _buildTextField(daysController, "No. of Days Admitted", isNumber: true),
                _buildTextField(roomController, "Room Charges per Day", isNumber: true),
                _buildTextField(doctorController, "Doctor Fees", isNumber: true),
                _buildTextField(medicineController, "Medicine Charges", isNumber: true),
                _buildTextField(otherController, "Other Charges", isNumber: true),

                SizedBox(height: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushNamed(
                        context,
                        '/result',
                        arguments: {
                          'name': nameController.text,
                          'id': idController.text,
                          'days': int.parse(daysController.text),
                          'room': double.parse(roomController.text),
                          'doctor': double.parse(doctorController.text),
                          'medicine': double.parse(medicineController.text),
                          'other': double.parse(otherController.text),
                        },
                      );
                    }
                  },
                  child: Text("Calculate Bill"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {bool isNumber = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: label,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please enter $label";
          }
          return null;
        },
      ),
    );
  }
}
