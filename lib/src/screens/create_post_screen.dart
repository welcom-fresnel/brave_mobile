import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../theme.dart';
import '../services/cloudinary_service.dart';

class CreatePostScreen extends StatefulWidget {
  static const routeName = '/create-post';
  const CreatePostScreen({Key? key}) : super(key: key);

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _ctrl = TextEditingController();
  final _picker = ImagePicker();
  File? _selectedImage;
  bool _isUploading = false;
  String? _uploadedUrl;
  String? _error;

  static const _backendBaseUrl = 'http://10.0.2.2:3000';
  // Use http://localhost:3000 for iOS simulator, or your machine IP for a physical device.

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked == null) return;
    setState(() {
      _selectedImage = File(picked.path);
      _uploadedUrl = null;
      _error = null;
    });
  }

  Future<void> _submitPost() async {
    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please pick an image before posting.')));
      return;
    }
    if (_ctrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please add a caption or post text.')));
      return;
    }

    setState(() {
      _isUploading = true;
      _error = null;
    });

    final service = CloudinaryService(backendBaseUrl: _backendBaseUrl);

    try {
      final url = await service.uploadImage(_selectedImage!);
      setState(() {
        _uploadedUrl = url;
      });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Image uploaded successfully.')));
      // Here you can send post text + url to your backend or Firestore.
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _isUploading = false;
      });
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Post')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Expanded(
              child: TextField(
                controller: _ctrl,
                maxLines: null,
                expands: true,
                decoration: const InputDecoration(hintText: 'Share something...'),
              ),
            ),
            if (_selectedImage != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(_selectedImage!, height: 180, width: double.infinity, fit: BoxFit.cover),
              ),
            ],
            if (_uploadedUrl != null) ...[
              const SizedBox(height: 12),
              Text('Uploaded URL:', style: TextStyle(color: BraveColors.textSecondary)),
              SelectableText(_uploadedUrl!, style: TextStyle(color: BraveColors.primary)),
            ],
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: Colors.redAccent)),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                IconButton(onPressed: _pickImage, icon: const Icon(Icons.image)),
                const Spacer(),
                ElevatedButton(
                  onPressed: _isUploading ? null : _submitPost,
                  child: _isUploading ? const CircularProgressIndicator.adaptive() : const Text('Post'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
