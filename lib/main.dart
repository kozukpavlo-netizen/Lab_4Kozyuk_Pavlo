import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Валідація URL за допомогою RegExp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,),
      home: const ValidationScreen(),);}}
class ValidationScreen extends StatefulWidget {
  const ValidationScreen({super.key});
  @override
  State<ValidationScreen> createState() => _ValidationScreenState();}
class _ValidationScreenState extends State<ValidationScreen> {
  final _formKey = GlobalKey<FormState>();
  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Валідація успішна! URL-адреса коректна.'),
          backgroundColor: Colors.green,),);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Помилка валідації! Невірний формат URL.'),
          backgroundColor: Colors.red,),);}}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Лабораторна робота №4 (Варіант 4)'),
        backgroundColor: Colors.blue.shade100,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Перевірка коректності URL-адреси',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Веб-адреса (URL)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.link),
                    hintText: 'https://example.com',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Поле URL-адреси обов\'язкове';}
                    final urlRegex = RegExp(r'^https?://(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$');
                    if (!urlRegex.hasMatch(value)) {
                      return 'Невірний формат. Має починатися з http:// або https://';
                    }
                    return null;},),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: _submitForm,
                  icon: const Icon(Icons.verified_user),
                  label: const Text('Перевірити дані', style: TextStyle(fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    backgroundColor: Colors.blue.shade600,
                    foregroundColor: Colors.white,
                    ),),],),),),),);}}