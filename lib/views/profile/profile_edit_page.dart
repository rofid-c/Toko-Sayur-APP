import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as p; // Added import for path package
import 'package:mime/mime.dart' as mime; // Added import for mime package
import 'package:flutter/foundation.dart'; // Added import for kIsWeb

import '../../core/components/app_back_button.dart';
import '../../core/constants/constants.dart';

class ProfileEditPage extends StatefulWidget {
  const ProfileEditPage({super.key});

  @override
  State<ProfileEditPage> createState() => _ProfileEditPageState();
}

class _ProfileEditPageState extends State<ProfileEditPage> {
  final _supabase = Supabase.instance.client;
  final _formKey = GlobalKey<FormState>();

  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  bool _isLoading = true;
  String? _errorMessage;
  String? _imageUrl;
  XFile? _pickedFile; // Modified to store XFile object

  @override
  void initState() {
    super.initState();
    _getProfile();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _getProfile() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
    });

    try {
      final userId = _supabase.auth.currentUser!.id;
      final data =
          await _supabase.from('profiles').select().eq('id', userId).single();

      if (mounted && data != null) {
        _fullNameController.text = data['full_name'] ?? '';
        _phoneController.text = data['phone_number'] ?? '';
        _addressController.text = data['address'] ?? '';
        _imageUrl = data['images'];
      }
    } on PostgrestException catch (e) {
      _setErrorMessage(e.message);
    } catch (e) {
      _setErrorMessage("An unexpected error occurred.");
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    try {
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (picked != null && mounted) {
        setState(() {
          _pickedFile = picked;
        });
      }
    } catch (e) {
      _setErrorMessage("Failed to pick image: $e");
    }
  }

  Future<String?> _uploadImage() async {
    if (_pickedFile == null) return null;

    final userId = _supabase.auth.currentUser!.id;

    String? contentType;
    String? fileExt;
    Uint8List fileBytes; // Use Uint8List for file content

    if (kIsWeb) {
      // For web, read bytes directly from XFile
      fileBytes = await _pickedFile!.readAsBytes();
      contentType = _pickedFile!.mimeType;
      // Extract extension from mimeType or filename for web
      if (contentType != null && contentType.startsWith('image/')) {
        fileExt = contentType.split('/').last.toLowerCase();
        if (fileExt == 'jpeg') fileExt = 'jpg';
      } else {
        // Fallback for web if mimeType is not reliable
        fileExt = p.extension(_pickedFile!.name).replaceAll('.', '').toLowerCase();
        contentType = mime.lookupMimeType(_pickedFile!.name);
        if (contentType == null || !contentType.startsWith('image/')) {
           _setErrorMessage('Unsupported image format or MIME type for web: $_pickedFile!.name');
           return null;
        }
      }
    } else {
      // For non-web platforms, use dart:io File
      final imageFile = File(_pickedFile!.path);
      fileBytes = await imageFile.readAsBytes();

      // Determine content type more robustly for non-web
      fileExt = p.extension(_pickedFile!.path).replaceAll('.', '').toLowerCase();
      contentType = mime.lookupMimeType(_pickedFile!.path);

      if (contentType == null || !contentType.startsWith('image/')) {
        _setErrorMessage('Unsupported image format: .$fileExt. Please use JPG, PNG, GIF, or WEBP.');
        return null;
      }
      // Ensure fileExt is consistent with content type
      String actualExtFromContentType = contentType.split('/').last.toLowerCase();
      if (actualExtFromContentType == 'jpeg') actualExtFromContentType = 'jpg';
      if (fileExt != actualExtFromContentType) {
        fileExt = actualExtFromContentType;
      }
    }

    // Final check for supported image types
    if (!['jpg', 'png', 'gif', 'webp'].contains(fileExt) || contentType == null || !contentType.startsWith('image/')) {
      _setErrorMessage('Unsupported image format: .$fileExt. Please use JPG, PNG, GIF, or WEBP.');
      return null;
    }

    final fileName = '${DateTime.now().millisecondsSinceEpoch}.$fileExt';
    final imagePath = '$userId/$fileName';

    try {
      await _supabase.storage.from('imagetokosayur').uploadBinary(
            imagePath,
            fileBytes, // Use the determined fileBytes
            fileOptions: FileOptions(
              upsert: true,
              contentType: contentType, // Use the determined contentType
            ),
          );

      final publicUrl = _supabase.storage.from('imagetokosayur').getPublicUrl(imagePath);

      if (publicUrl.isNotEmpty) {
        return publicUrl;
      } else {
        _setErrorMessage('Failed to get public URL for the uploaded image.');
        return null;
      }
    } on StorageException catch (e) {
      _setErrorMessage('Failed to upload image: ${e.message}');
      return null;
    } catch (e) {
      _setErrorMessage('An unexpected error occurred during image upload: $e');
      return null;
    }
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      String? newImageUrl = _imageUrl;
      if (_pickedFile != null) {
        newImageUrl = await _uploadImage();
        if (newImageUrl == null) {
          if (mounted) setState(() => _isLoading = false);
          return;
        }
      }

      final updates = {
        'full_name': _fullNameController.text.trim(),
        'phone_number': _phoneController.text.trim(),
        'address': _addressController.text.trim(),
        'images': newImageUrl,
      };

      await _supabase
          .from('profiles')
          .update(updates)
          .eq('id', _supabase.auth.currentUser!.id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Profile updated successfully!")),
        );
        Navigator.of(context).pop();
      }
    } on PostgrestException catch (e) {
      _setErrorMessage(e.message);
    } catch (e) {
      _setErrorMessage("An unexpected error occurred.");
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _setErrorMessage(String? message) {
    if (mounted) {
      final errorMessage = message ?? "An unknown error occurred.";
      setState(() {
        _errorMessage = errorMessage;
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardColor,
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text('Edit Profile'),
        backgroundColor: AppColors.cardColor,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Container(
                color: AppColors.scaffoldBackground,
                child: Padding(
                  padding: const EdgeInsets.all(AppDefaults.padding),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: AppDefaults.padding),
                        _buildAvatar(),
                        const SizedBox(height: AppDefaults.padding * 2),
                        _buildTextField(
                          controller: _fullNameController,
                          label: "Full Name",
                          validator: (value) =>
                              value!.isEmpty ? "Name cannot be empty" : null,
                        ),
                        const SizedBox(height: AppDefaults.padding),
                        _buildTextField(
                          controller: _phoneController,
                          label: "Phone Number",
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: AppDefaults.padding),
                        _buildTextField(
                          controller: _addressController,
                          label: "Address",
                          maxLines: 3,
                        ),
                        const SizedBox(height: AppDefaults.padding * 2),
                        ElevatedButton(
                          onPressed: _isLoading ? null : _updateProfile,
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Text('Save Changes'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildAvatar() {
    ImageProvider backgroundImage;

    if (_pickedFile != null) { // Use _pickedFile for displaying new image
      backgroundImage = FileImage(File(_pickedFile!.path));
    } else if (_imageUrl != null && _imageUrl!.isNotEmpty) {
      backgroundImage = NetworkImage(_imageUrl!);
    } else {
      backgroundImage = const AssetImage('assets/images/RakaMp.jpg');
    }

    return Center(
      child: Stack(
        children: [
          CircleAvatar(
            radius: 60,
            backgroundImage: backgroundImage,
            onBackgroundImageError: (exception, stackTrace) {
              if (mounted) {
                setState(() {
                  _imageUrl = null;
                });
              }
            },
          ),
          Positioned(
            bottom: 0,
            right: 4,
            child: GestureDetector(
              onTap: _pickImage,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary,
                ),
                child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDefaults.radius),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: AppColors.cardColor,
          ),
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
        ),
      ],
    );
  }
}