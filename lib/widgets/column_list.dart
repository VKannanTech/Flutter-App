import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../models/transaction.dart';
import '../providers/transaction_provider.dart';
import 'transaction_card.dart';

class ColumnList extends StatelessWidget {
  final String title;
  final List<Transaction> transactions;
  final String status;

  const ColumnList({
    Key? key,
    required this.title,
    required this.transactions,
    required this.status,
  }) : super(key: key);

  Color _getColumnColor(BuildContext context) {
    switch (status) {
      case 'Pending':
        return Theme.of(context).colorScheme.primary.withOpacity(0.1);
      case 'Completed':
        return Theme.of(context).colorScheme.secondary.withOpacity(0.1);
      case 'Flagged for Review':
        return Theme.of(context).colorScheme.tertiary.withOpacity(0.1);
      default:
        return Colors.grey.withOpacity(0.1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLargeScreen = screenWidth > 600;

    Widget buildColumn() {
      return DragTarget<Transaction>(
        onAccept: (Transaction data) {
          // Make sure the transaction isn't already in this status
          if (data.status != status) {
            Provider.of<TransactionProvider>(context, listen: false)
                .moveTransaction(data, status);
          }
        },
        onWillAccept: (Transaction? data) {
          // Accept if the transaction exists and has a different status
          return data != null && data.status != status;
        },
        builder: (context, candidateData, rejectedData) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: EdgeInsets.all(isLargeScreen ? 8.0 : 4.0),
            decoration: BoxDecoration(
              color: candidateData.isNotEmpty
                  ? _getColumnColor(context).withOpacity(0.4)
                  : _getColumnColor(context),
              border: Border.all(
                color: candidateData.isNotEmpty
                    ? Theme.of(context).colorScheme.primary.withOpacity(0.8)
                    : Theme.of(context).colorScheme.primary.withOpacity(0.3),
                width: candidateData.isNotEmpty ? 2.0 : 1.0,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Important: prevents overflow
              children: [
                // Fixed header container
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: isLargeScreen ? 12.0 : 8.0,
                    vertical: isLargeScreen ? 12.0 : 8.0,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                  ),
                  child: Text(
                    '$title (${transactions.length})',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: isLargeScreen ? 16 : 14,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Flexible content area
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8.0),
                    child: transactions.isEmpty
                        ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.inbox_outlined,
                            size: isLargeScreen ? 48 : 32,
                            color: Colors.grey.withOpacity(0.5),
                          ),
                          SizedBox(height: isLargeScreen ? 8 : 4),
                          Flexible(
                            child: Text(
                              'Drop transactions here',
                              style: TextStyle(
                                color: Colors.grey.withOpacity(0.7),
                                fontSize: isLargeScreen ? 14 : 12,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    )
                        : ListView.builder(
                      shrinkWrap: true,
                      physics: const ClampingScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: transactions.length,
                      itemBuilder: (context, index) {
                        final transaction = transactions[index];
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: isLargeScreen ? 8.0 : 4.0,
                          ),
                          child: Draggable<Transaction>(
                            data: transaction,
                            dragAnchorStrategy: pointerDragAnchorStrategy,
                            feedback: Material(
                              elevation: 12.0,
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                width: isLargeScreen
                                    ? screenWidth / 3 - 32
                                    : screenWidth * 0.8,
                                constraints: BoxConstraints(
                                  maxWidth: isLargeScreen ? 300 : 250,
                                  minWidth: 150,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: TransactionCard(
                                  transaction: transaction,
                                  isDragging: true,
                                ),
                              ),
                            ),
                            childWhenDragging: Opacity(
                              opacity: 0.3,
                              child: Transform.scale(
                                scale: 0.95,
                                child: TransactionCard(
                                  transaction: transaction,
                                ),
                              ),
                            ),
                            child: TransactionCard(
                              transaction: transaction,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }

    return Expanded(
      child: buildColumn().animate().fadeIn(
        duration: 500.ms,
        curve: Curves.easeInOut,
      ),
    );
  }
}