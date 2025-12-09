
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import 'package:myapp/src/providers/auth_provider.dart';
import 'package:myapp/src/providers/temp_data_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker _picker = ImagePicker();
  bool _isEditing = false;

  void _pickImage(ImageSource source, {bool isBackground = false}) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      if (!mounted) return;
      final tempDataProvider = Provider.of<TempDataProvider>(context, listen: false);
      setState(() {
        if (isBackground) {
          tempDataProvider.updateProfile(backgroundPath: pickedFile.path);
        } else {
          tempDataProvider.updateProfile(picturePath: pickedFile.path);
        }
      });
    }
  }

  void _showImageSourceDialog({bool isBackground = false}) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: <Widget>[
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Photo Library'),
              onTap: () {
                _pickImage(ImageSource.gallery, isBackground: isBackground);
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('Camera'),
              onTap: () {
                _pickImage(ImageSource.camera, isBackground: isBackground);
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tempDataProvider = Provider.of<TempDataProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);

    final bioController = TextEditingController(text: tempDataProvider.profileBio ?? '');
    final genresController = TextEditingController(text: tempDataProvider.favoriteGenres.join(', '));

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          "My Profile",
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.go('/home'),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            if (_isEditing) {
              // Save the data
              final tempDataProvider = Provider.of<TempDataProvider>(context, listen: false);
              tempDataProvider.updateProfile(bio: bioController.text);
              final genres = genresController.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
              tempDataProvider.updateProfile(genres: genres);
            }
            _isEditing = !_isEditing;
          });
        },
        child: Icon(_isEditing ? Icons.save : Icons.edit),
      ),
      body: Stack(
        children: [
          // Background Image
          tempDataProvider.profileBackgroundPath != null
              ? Image.file(
                  File(tempDataProvider.profileBackgroundPath!),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                )
              : Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [colorScheme.primary, colorScheme.secondary],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
          // Content
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  // Profile Picture
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.white.withAlpha(204),
                    backgroundImage: tempDataProvider.profilePicturePath != null
                        ? FileImage(File(tempDataProvider.profilePicturePath!))
                        : null,
                    child: tempDataProvider.profilePicturePath == null
                        ? Icon(
                            Icons.person,
                            size: 60,
                            color: colorScheme.primary,
                          )
                        : null,
                  ),
                  if (_isEditing)
                    Padding(
                      padding: const EdgeInsets.only(top: 16.0),
                      child: ElevatedButton(
                        onPressed: () => _showImageSourceDialog(),
                        child: const Text('Change Profile Picture'),
                      ),
                    ),
                  const SizedBox(height: 16),
                  // Username
                  Text(
                    authProvider.currentUser?.name ?? 'user_name',
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Bio Section
                  _buildEditableSection(
                    context: context,
                    title: 'Bio',
                    controller: bioController,
                    hintText: 'Tell us about yourself...',
                    isEditing: _isEditing,
                  ),
                  const SizedBox(height: 24),
                  // Favorite Genres Section
                  _buildEditableSection(
                    context: context,
                    title: 'Favorite Genres',
                    controller: genresController,
                    hintText: 'Separate genres with a comma',
                    isEditing: _isEditing,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditableSection({
    required BuildContext context,
    required String title,
    required TextEditingController controller,
    required String hintText,
    required bool isEditing,
  }) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: Colors.white.withAlpha(26),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              readOnly: !isEditing,
              style: TextStyle(color: Colors.white.withAlpha(isEditing ? 255 : 230)),
              decoration: InputDecoration(
                hintText: isEditing ? hintText : (controller.text.isEmpty ? 'No $title yet.' : ''),
                hintStyle: TextStyle(color: Colors.white.withAlpha(178)),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: isEditing
                    ? UnderlineInputBorder(
                        borderSide: BorderSide(color: colorScheme.primary),
                      )
                    : InputBorder.none,
              ),
              maxLines: title == 'Bio' ? 3 : null,
            ),
          ],
        ),
      ),
    );
  }
}
