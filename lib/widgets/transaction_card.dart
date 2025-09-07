import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/transaction.dart';

class TransactionCard extends StatelessWidget {
  final Transaction transaction;
  final bool isDragging;

  const TransactionCard({
    Key? key,
    required this.transaction,
    this.isDragging = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardHeight = screenWidth > 600 ? 100.0 : 80.0;

    return Animate(
      effects: const [
        FadeEffect(duration: Duration(milliseconds: 500), curve: Curves.easeInOut),
      ],
      child: SizedBox(
        width: double.infinity,
        height: cardHeight,
        child: Card(
          elevation: isDragging ? 8.0 : 4.0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: EdgeInsets.symmetric(
            vertical: screenWidth > 600 ? 8.0 : 4.0,
            horizontal: screenWidth > 600 ? 12.0 : 8.0,
          ),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(
              horizontal: screenWidth > 600 ? 20.0 : 16.0,
              vertical: screenWidth > 600 ? 12.0 : 8.0,
            ),
            title: Text(
              transaction.name,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              transaction.date,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Text(
              '\$${transaction.amount.toStringAsFixed(2)}',
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}