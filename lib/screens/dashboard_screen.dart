import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/transaction_provider.dart';
import '../widgets/column_list.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  void _showToast(BuildContext context, String message) {
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final transactionProvider = Provider.of<TransactionProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isLargeScreen = screenWidth > 600;
    final isVerySmallScreen = screenWidth < 400;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bank Transaction Manager',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text(
              'Organize Your Finances',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: Icon(
                themeProvider.themeMode == ThemeMode.light
                    ? Icons.dark_mode
                    : Icons.light_mode,
                key: ValueKey(themeProvider.themeMode),
              ),
            ),
            onPressed: () {
              themeProvider.toggleTheme();
            },
          ),
        ],
        elevation: 4,
        shadowColor: Theme.of(context).colorScheme.primary.withOpacity(0.3),
      ),
      body: isLargeScreen ? _buildLargeScreenLayout(
        context,
        transactionProvider,
        screenHeight,
        isLargeScreen,
        isVerySmallScreen,
      ) : _buildSmallScreenLayout(
        context,
        transactionProvider,
        screenHeight,
        isLargeScreen,
        isVerySmallScreen,
      ),
    );
  }

  Widget _buildLargeScreenLayout(
      BuildContext context,
      TransactionProvider transactionProvider,
      double screenHeight,
      bool isLargeScreen,
      bool isVerySmallScreen,
      ) {
    return Column(
      children: [
        // Summary Section
        _buildSummaryCard(context, transactionProvider, isLargeScreen, isVerySmallScreen),

        // Main Content - Fixed height for large screens
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(isLargeScreen ? 16.0 : 8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ColumnList(
                  title: 'Pending',
                  transactions: transactionProvider.pending,
                  status: 'Pending',
                ),
                ColumnList(
                  title: 'Completed',
                  transactions: transactionProvider.completed,
                  status: 'Completed',
                ),
                ColumnList(
                  title: 'Flagged for Review',
                  transactions: transactionProvider.flagged,
                  status: 'Flagged for Review',
                ),
              ],
            ),
          ),
        ),

        // Action Buttons
        _buildActionButtons(context, transactionProvider, isLargeScreen),
      ],
    );
  }

  Widget _buildSmallScreenLayout(
      BuildContext context,
      TransactionProvider transactionProvider,
      double screenHeight,
      bool isLargeScreen,
      bool isVerySmallScreen,
      ) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(isLargeScreen ? 16.0 : 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Summary Section
            _buildSummaryCard(context, transactionProvider, isLargeScreen, isVerySmallScreen),

            // Main Content - Each column with fixed height for small screens
            SizedBox(
              height: screenHeight * 0.25, // Reduced height per section
              child: ColumnList(
                title: 'Pending',
                transactions: transactionProvider.pending,
                status: 'Pending',
              ),
            ),
            const SizedBox(height: 8),

            SizedBox(
              height: screenHeight * 0.25,
              child: ColumnList(
                title: 'Completed',
                transactions: transactionProvider.completed,
                status: 'Completed',
              ),
            ),
            const SizedBox(height: 8),

            SizedBox(
              height: screenHeight * 0.25,
              child: ColumnList(
                title: 'Flagged for Review',
                transactions: transactionProvider.flagged,
                status: 'Flagged for Review',
              ),
            ),

            const SizedBox(height: 16),

            // Action Buttons
            _buildActionButtons(context, transactionProvider, isLargeScreen),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
      BuildContext context,
      TransactionProvider transactionProvider,
      bool isLargeScreen,
      bool isVerySmallScreen,
      ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.all(isLargeScreen ? 16.0 : 8.0),
      child: Padding(
        padding: EdgeInsets.all(isLargeScreen ? 16.0 : 12.0),
        child: isVerySmallScreen
            ? Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Total: ${transactionProvider.totalTransactions} (\$${transactionProvider.totalAmount.toStringAsFixed(2)})',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              'Pending: ${transactionProvider.pendingCount} (\$${transactionProvider.pendingAmount.toStringAsFixed(2)})',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              'Completed: ${transactionProvider.completedCount} (\$${transactionProvider.completedAmount.toStringAsFixed(2)})',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildSummaryColumn(
              context,
              'Total',
              '${transactionProvider.totalTransactions}',
              '\$${transactionProvider.totalAmount.toStringAsFixed(2)}',
              isLargeScreen,
            ),
            _buildSummaryColumn(
              context,
              'Pending',
              '${transactionProvider.pendingCount}',
              '\$${transactionProvider.pendingAmount.toStringAsFixed(2)}',
              isLargeScreen,
            ),
            _buildSummaryColumn(
              context,
              'Completed',
              '${transactionProvider.completedCount}',
              '\$${transactionProvider.completedAmount.toStringAsFixed(2)}',
              isLargeScreen,
            ),
          ],
        ),
      ),
    ).animate(
      effects: const [
        FadeEffect(duration: Duration(milliseconds: 700), curve: Curves.easeInOut),
      ],
    );
  }

  Widget _buildSummaryColumn(
      BuildContext context,
      String title,
      String count,
      String amount,
      bool isLargeScreen,
      ) {
    return Flexible(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            count,
            style: TextStyle(
              fontSize: isLargeScreen ? 24 : 20,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            amount,
            style: Theme.of(context).textTheme.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(
      BuildContext context,
      TransactionProvider transactionProvider,
      bool isLargeScreen,
      ) {
    return Container(
      padding: EdgeInsets.all(isLargeScreen ? 12.0 : 8.0),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 8.0,
        runSpacing: 8.0,
        children: [
          ElevatedButton.icon(
            icon: const Icon(Icons.undo, size: 16),
            label: const Text('Undo'),
            onPressed: () {
              transactionProvider.undoLastAction();
              _showToast(context, 'Last action undone!');
            },
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.sort, size: 16),
            label: const Text('Sort Pending'),
            onPressed: () {
              transactionProvider.sortTransactions('Pending', true);
              _showToast(context, 'Pending sorted by amount (asc)');
            },
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.sort, size: 16),
            label: const Text('Sort Completed'),
            onPressed: () {
              transactionProvider.sortTransactions('Completed', true);
              _showToast(context, 'Completed sorted by amount (asc)');
            },
          ),
        ],
      ),
    );
  }
}