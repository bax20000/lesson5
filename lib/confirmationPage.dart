import 'package:flutter/material.dart';

class ConfirmationPage extends StatelessWidget {
  final String productTitle;

  ConfirmationPage({
    required this.productTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Подтверждение'),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 120,
              ),
              SizedBox(height: 20),
              Text(
                'Заказ успешно оформлен',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              Text(
                productTitle,
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(
                    context,
                    (route) => route.isFirst,
                  );
                },
                child: Text('Вернуться в каталог'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}