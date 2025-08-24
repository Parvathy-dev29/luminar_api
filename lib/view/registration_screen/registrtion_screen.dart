// import 'package:flutter/material.dart';
// import 'package:luminar_api/controller/registration_controller.dart';
// import 'package:provider/provider.dart';

// class RegistrationScreen extends StatefulWidget {
//   @override
//   _RegistrationScreenState createState() => _RegistrationScreenState();
// }

// class _RegistrationScreenState extends State<RegistrationScreen> {
//   final _formKey = GlobalKey<FormState>();

//   final nameController = TextEditingController();
//   final phoneController = TextEditingController();
//   final placeController = TextEditingController();
//   final pincodeController = TextEditingController();
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.purpleAccent, Colors.tealAccent],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Center(
//           child: SingleChildScrollView(
//             padding: EdgeInsets.all(20),
//             child: Card(
//               elevation: 12,
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//               child: Padding(
//                 padding: const EdgeInsets.all(24.0),
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     children: [
//                       Text(
//                         'Create Account',
//                         style: TextStyle(
//                           fontSize: 28,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.deepPurple,
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                       textenter(Icons.person, 'Name', nameController ),
//                       textenter(Icons.phone, 'Phone', phoneController, isNumeric: true),
//                       textenter(Icons.location_on, 'Place', placeController),
//                       textenter(Icons.pin_drop, 'Pincode', pincodeController, isNumeric: true),
//                       textenter(Icons.email, 'Email', emailController, isEmail: true),
//                       textenter(Icons.lock, 'Password', passwordController, isPassword: true),
//                       SizedBox(height: 30),
//                       ElevatedButton.icon(
//                         icon: Icon(Icons.check_circle_outline),
//                         label: Text('Register', style: TextStyle(fontSize: 18)),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.deepPurple,
//                           padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                         ),
//                         onPressed: () {
//                           if (_formKey.currentState!.validate()) {
//                             context.read<RegistrationController>().register(
//                                   name: nameController.text,
//                                   phone: double.tryParse(phoneController.text) ?? 0,
//                                   place: placeController.text,
//                                   pincode: int.tryParse(pincodeController.text) ?? 0,
//                                   email: emailController.text,
//                                   password: passwordController.text,
//                                 );
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text('Welcome, ${nameController.text}! 🎉')),
//                             );
//                           }
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget textenter(IconData icon, String label, TextEditingController controller,
//       {bool isNumeric = false, bool isEmail = false, bool isPassword = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: isNumeric ? TextInputType.number : isEmail ? TextInputType.emailAddress : TextInputType.text,
//         obscureText: isPassword,
//         decoration: InputDecoration(
//           prefixIcon: Icon(icon, color: Colors.deepPurple),
//           labelText: label,
//           filled: true,
//           fillColor: Colors.white,
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//         // validator: (value) {
//         //   if (value == null || value.trim().isEmpty) return '$label is required';
//         //   if (isEmail && !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) return 'Enter a valid email';
//         //   if (isNumeric && int.tryParse(value) == null) return 'Enter a valid number';
//         //   return null;
//         // },
//       ),
//     );
//   }
// }
