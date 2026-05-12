import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HtmlValidationPage(),
    );
  }
}

class HtmlValidationPage extends StatefulWidget {
  @override
  State<HtmlValidationPage> createState() => _HtmlValidationPageState();
}

class _HtmlValidationPageState extends State<HtmlValidationPage> {
  final _formKey = GlobalKey<FormBuilderState>();

  void checkTag() {
    bool isValid = _formKey.currentState?.saveAndValidate() ?? false;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isValid ? 'Успіх' : 'Помилка'),
        content: Text(
          isValid
              ? 'HTML-тег введено правильно'
              : 'Невірний HTML-тег',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Валідація HTML-тегу'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          child: Column(
            children: [
              FormBuilderTextField(
                name: 'htmlTag',
                decoration: const InputDecoration(
                  labelText: 'HTML-тег',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введіть HTML-тег';
                  }

                  if (!RegExp(
                    r'^<[a-zA-Z][a-zA-Z0-9]*>$',
                  ).hasMatch(value)) {
                    return 'Невірний HTML-тег';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: checkTag,
                child: const Text('Перевірити'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}