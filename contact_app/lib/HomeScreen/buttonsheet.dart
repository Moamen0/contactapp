import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class AddNameBottomSheet extends StatefulWidget {
  final Function(Map<String, String>) onAdd;

  const AddNameBottomSheet({
    super.key,
    required this.onAdd,
  });

  @override
  State<AddNameBottomSheet> createState() => _AddNameBottomSheetState();
}

class _AddNameBottomSheetState extends State<AddNameBottomSheet> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  String displayName = "User Name";
  String displayEmail = "example@email.com";
  String displayPhone = "+200000000000";
  File? _selectedImage;

  @override
  void initState() {
    super.initState();

    _nameController.addListener(() {
      setState(() {
        displayName =
            _nameController.text.isEmpty ? "User Name" : _nameController.text;
      });
    });

    _emailController.addListener(() {
      setState(() {
        displayEmail = _emailController.text.isEmpty
            ? "example@email.com"
            : _emailController.text;
      });
    });

    _phoneController.addListener(() {
      setState(() {
        displayPhone = _phoneController.text.isEmpty
            ? "+200000000000"
            : _phoneController.text;
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xff29384D),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Choose Image Source',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xffFFF1D4),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildImageOption(
                    icon: Icons.camera_alt,
                    label: 'Camera',
                    onTap: () => _pickImage(ImageSource.camera),
                  ),
                  _buildImageOption(
                    icon: Icons.photo_library,
                    label: 'Gallery',
                    onTap: () => _pickImage(ImageSource.gallery),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (_selectedImage != null)
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _selectedImage = null;
                    });
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.delete, color: Colors.red),
                  label: const Text(
                    'Remove Image',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildImageOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        decoration: BoxDecoration(
          color: const Color(0xffFFF1D4),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: const Color(0xff29384D),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xff29384D),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 800,
        maxHeight: 800,
      );

      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(pickedFile.path);
        });
      }

      Navigator.pop(context);
    } catch (e) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking image: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xff29384D),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
          16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 16),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: const Color(0xffFFF1D4),
                          width: 2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(13),
                        child: Container(
                          color: const Color(0xff1a2332),
                          child: InkWell(
                            onTap: _showImagePickerOptions,
                            child: _selectedImage != null
                                ? Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      Image.file(
                                        _selectedImage!,
                                        fit: BoxFit.cover,
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Colors.black.withOpacity(0.3),
                                        ),
                                        child: const Center(
                                          child: Icon(
                                            Icons.edit,
                                            color: Colors.white,
                                            size: 30,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : Lottie.asset(
                                    "assets/animations/image_picker.json",
                                    repeat: true,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.add_a_photo,
                                            size: 40,
                                            color: Color(0xffFFF1D4),
                                          ),
                                          SizedBox(height: 8),
                                          Text(
                                            'Add Photo',
                                            style: TextStyle(
                                              color: Color(0xffFFF1D4),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xffFFF1D4),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 1,
                          color: const Color(0xffFFF1D4).withOpacity(0.3),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          displayEmail,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xffFFF1D4),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 1,
                          color: const Color(0xffFFF1D4).withOpacity(0.3),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          displayPhone,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xffFFF1D4),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  style: const TextStyle(color: Color(0xffFFF1D4)),
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Enter User Name',
                    hintText: 'Moamen Abdallah',
                    hintStyle: const TextStyle(color: Color(0xffFFF1D4)),
                    prefixIcon:
                        const Icon(Icons.person, color: Color(0xffFFF1D4)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xffFFF1D4)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: Color(0xffFFF1D4), width: 2),
                    ),
                    labelStyle: const TextStyle(color: Color(0xffFFF1D4)),
                  ),
                  autofocus: true,
                ),
                const SizedBox(height: 16),
                TextField(
                  style: const TextStyle(color: Color(0xffFFF1D4)),
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Enter User Email',
                    hintText: 'john@example.com',
                    hintStyle: const TextStyle(color: Color(0xffFFF1D4)),
                    prefixIcon:
                        const Icon(Icons.email, color: Color(0xffFFF1D4)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xffFFF1D4)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: Color(0xffFFF1D4), width: 2),
                    ),
                    labelStyle: const TextStyle(color: Color(0xffFFF1D4)),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  style: const TextStyle(color: Color(0xffFFF1D4)),
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Enter User Phone',
                    hintText: '+1234567890',
                    hintStyle: const TextStyle(color: Color(0xffFFF1D4)),
                    prefixIcon:
                        const Icon(Icons.phone, color: Color(0xffFFF1D4)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xffFFF1D4)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: Color(0xffFFF1D4), width: 2),
                    ),
                    labelStyle: const TextStyle(color: Color(0xffFFF1D4)),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xffFFF1D4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      if (_nameController.text.trim().isNotEmpty) {
                        widget.onAdd({
                          'name': _nameController.text.trim(),
                          'email': _emailController.text.trim(),
                          'phone': _phoneController.text.trim(),
                          'imagePath': _selectedImage?.path ?? '',
                        });
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Enter User',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff29384D),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 19),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
