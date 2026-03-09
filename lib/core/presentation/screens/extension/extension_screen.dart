import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SnippetForm extends StatefulWidget {
  const SnippetForm({super.key});

  @override
  State<SnippetForm> createState() => _SnippetFormState();
}

class _SnippetFormState extends State<SnippetForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _contentController = TextEditingController();
  final TextEditingController _pageUrlController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();

  String _access = 'public';
  String? _selectedGroup;
  bool _isSaving = false;

  final List<String> _groups = [
    'None',
    'AI Researchers',
    'Flutter Devs',
    'Writers',
  ];

  Future<void> _saveSnippet() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User not logged in')),
      );
      setState(() => _isSaving = false);
      return;
    }

    final snippetData = {
      'content': _contentController.text.trim(),
      'category': _categoryController.text.trim(),
      'pageUrl': _pageUrlController.text.trim(),
      'access': _access,
      'createdBy': currentUser.uid,
      'createdAt': FieldValue.serverTimestamp(),
      // groupId is omitted intentionally
    };

    await FirebaseFirestore.instance.collection('snippets').add(snippetData);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Snippet saved successfully')),
    );

    setState(() => _isSaving = false);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _contentController.dispose();
    _pageUrlController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _selectedGroup ??= _groups.first;

    return Scaffold(
      appBar: AppBar(title: const Text('Save Snippet')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _contentController,
                maxLines: 5,
                decoration: const InputDecoration(labelText: 'Content'),
                validator: (val) => val == null || val.isEmpty ? 'Enter content' : null,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(labelText: 'Category'),
                validator: (val) => val == null || val.isEmpty ? 'Enter category' : null,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _pageUrlController,
                decoration: const InputDecoration(labelText: 'Page URL'),
                validator: (val) => val == null || val.isEmpty ? 'Enter page URL' : null,
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Access'),
                value: _access,
                items: const ['public', 'private']
                    .map((val) => DropdownMenuItem(value: val, child: Text(val)))
                    .toList(),
                onChanged: (val) => setState(() => _access = val!),
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Group (UI only)'),
                value: _selectedGroup,
                items: _groups
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedGroup = val),
              ),

              const SizedBox(height: 24),

              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: Text(_isSaving ? 'Saving...' : 'Save Snippet'),
                onPressed: _isSaving ? null : _saveSnippet,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
