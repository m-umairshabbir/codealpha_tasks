import 'package:flutter/material.dart';
import 'package:snipscholar/core/Config/colors/colors.dart';

class ExplanationSummaryScreen extends StatelessWidget {
  const ExplanationSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Snippet Details"),
        foregroundColor: Colors.white,
        backgroundColor:AppColors.teal,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 12,
                      offset: const Offset(0, 8),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(20),
                ),
                width: isWide ? 700 : double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Explained Text",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.teal,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "This is an example explanation of the snippet. It helps the user understand the copied content more clearly with context.It helps the user understand the copied content more clearly with contextIt helps the user understand the copied content more clearly with contextIt helps the user understand the copied content more clearly with contextIt helps the user understand the copied content more clearly with contextIt helps the user understand the copied content more clearly with contextIt helps the user understand the copied content more clearly with contextIt helps the user understand the copied content more clearly with context",
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 20),


                    const SizedBox(height: 20),
                    const Text(
                      "Category",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: "Technology",
                      items: const [
                        DropdownMenuItem(
                          value: "Technology",
                          child: Text("Technology"),
                        ),
                        DropdownMenuItem(
                          value: "Health",
                          child: Text("Health"),
                        ),
                        DropdownMenuItem(
                          value: "Education",
                          child: Text("Education"),
                        ),
                      ],
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // Add save logic
                        },
                        icon: const Icon(Icons.save),
                        label: const Text("Save Snippet"),
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 15,
                          ),
                          backgroundColor: AppColors.teal,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 6,
                          textStyle: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
