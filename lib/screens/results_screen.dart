import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../services/decision_service.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result = Provider.of<DecisionService>(context).currentResult;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFF1A1A2E),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          // --- ADDED BACK BUTTON ---
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.cyanAccent),
            onPressed: () {
              // This pops the current screen and returns to the Home Screen
              Navigator.of(context).pop();
            },
          ),
          // -------------------------
          title: const Text(
            'Analysis Results',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          bottom: TabBar(
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: Colors.cyanAccent.withOpacity(0.1),
            ),
            indicatorSize: TabBarIndicatorSize.label,
            dividerColor: Colors.transparent,
            labelColor: Colors.cyanAccent,
            unselectedLabelColor: Colors.white60,
            tabs: const [
              Tab(text: 'Pros/Cons'),
              Tab(text: 'Comparison'),
              Tab(text: 'SWOT'),
            ],
          ),
        ),
        body: Container(
          margin: const EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: TabBarView(
            children: [
              _styledMarkdown(result?.prosAndCons ?? "No data available"),
              _styledMarkdown(result?.comparisonTable ?? "No data available"),
              _styledMarkdown(result?.swotAnalysis ?? "No data available"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _styledMarkdown(String data) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Markdown(
        data: data,
        styleSheet: MarkdownStyleSheet(
          p: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
          h1: const TextStyle(
            color: Colors.cyanAccent,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          h2: const TextStyle(
            color: Colors.cyanAccent,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
          listBullet: const TextStyle(color: Colors.cyanAccent, fontSize: 16),
          tableBody: const TextStyle(color: Colors.white, fontSize: 14),
          tableHead: const TextStyle(
            color: Colors.cyanAccent,
            fontWeight: FontWeight.bold,
          ),
          tableBorder: TableBorder.all(color: Colors.white24, width: 1),
        ),
      ),
    );
  }
}