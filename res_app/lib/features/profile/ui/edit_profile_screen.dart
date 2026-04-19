// import 'package:flutter/material.dart';
// import 'package:res_app/core/constants/app_colors.dart';
// import '../data/models/user_model.dart';

// class EditProfileScreen extends StatefulWidget {
//   final UserModel user;

//   const EditProfileScreen({super.key, required this.user});

//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }

// class _EditProfileScreenState extends State<EditProfileScreen> {
//   final _formKey = GlobalKey<FormState>();
//   late TextEditingController _nameController;
//   late TextEditingController _emailController;
//   late TextEditingController _phoneController;

//   @override
//   void initState() {
//     super.initState();
//     _nameController = TextEditingController(text: widget.user.name);
//     _emailController = TextEditingController(text: widget.user.email);
//     _phoneController = TextEditingController(text: widget.user.phone);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         title: const Text('Edit Profile', style: TextStyle(color: Colors.white)),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       body: Container(
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
//           ),
//         ),
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.fromLTRB(20, 120, 20, 20),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 _buildImagePicker(),
//                 const SizedBox(height: 40),
//                 _buildTextField(_nameController, 'Restaurant Name', Icons.store),
//                 const SizedBox(height: 20),
//                 _buildTextField(_emailController, 'Email Address', Icons.email, isEmail: true),
//                 const SizedBox(height: 20),
//                 _buildTextField(_phoneController, 'Phone Number', Icons.phone, isPhone: true),
//                 const SizedBox(height: 40),
//                 _buildSaveButton(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildImagePicker() {
//     return Stack(
//       children: [
//         CircleAvatar(
//           radius: 60,
//           backgroundColor: AppColors.fieldBackground,
//           backgroundImage: widget.user.profileImage != null ? NetworkImage(widget.user.profileImage!) : null,
//           child: widget.user.profileImage == null ? const Icon(Icons.person, size: 60, color: Colors.white24) : null,
//         ),
//         Positioned(
//           bottom: 0,
//           right: 0,
//           child: CircleAvatar(
//             backgroundColor: AppColors.primaryBlue,
//             radius: 18,
//             child: IconButton(
//               icon: const Icon(Icons.camera_alt, size: 18, color: Colors.white),
//               onPressed: () {},
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool isEmail = false, bool isPhone = false}) {
//     return TextFormField(
//       controller: controller,
//       style: const TextStyle(color: Colors.white),
//       keyboardType: isEmail ? TextInputType.emailAddress : (isPhone ? TextInputType.phone : TextInputType.text),
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: const TextStyle(color: Colors.white60),
//         prefixIcon: Icon(icon, color: AppColors.primaryBlue),
//         filled: true,
//         fillColor: AppColors.fieldBackground,
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
//       ),
//       validator: (value) => value!.isEmpty ? 'Field required' : null,
//     );
//   }

//   Widget _buildSaveButton() {
//     return SizedBox(
//       width: double.infinity,
//       height: 55,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: AppColors.primaryBlue,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//         onPressed: () {
//           if (_formKey.currentState!.validate()) {
//             ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Changes Saved!')));
//             Navigator.pop(context);
//           }
//         },
//         child: const Text('Save Changes', style: TextStyle(color: Colors.white, fontSize: 16)),
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/features/profile/contrller/profile_controller.dart';
import '../data/models/user_model.dart';

class EditProfileScreen extends StatefulWidget {
  final UserModel user;

  const EditProfileScreen({super.key, required this.user});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _restaurantNameController;
  
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  final ProfileController _controller = Get.find<ProfileController>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name);
    _emailController = TextEditingController(text: widget.user.email);
    _phoneController = TextEditingController(text: widget.user.phone);
    _restaurantNameController = TextEditingController(text: widget.user.restaurantName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _restaurantNameController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Edit Profile', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 120, 20, 20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildImagePicker(),
                const SizedBox(height: 40),
                _buildTextField(_nameController, 'Personal Name', Icons.person),
                const SizedBox(height: 20),
                _buildTextField(_restaurantNameController, 'Restaurant Name', Icons.store),
                const SizedBox(height: 20),
                _buildTextField(_emailController, 'Email Address', Icons.email, isEmail: true),
                const SizedBox(height: 20),
                _buildTextField(_phoneController, 'Phone Number', Icons.phone, isPhone: true),
                const SizedBox(height: 40),
                Obx(() => _controller.isUpdating.value 
                  ? const CircularProgressIndicator(color: AppColors.primaryBlue)
                  : _buildSaveButton()
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImagePicker() {
    return Stack(
      children: [
        CircleAvatar(
          radius: 60,
          backgroundColor: AppColors.fieldBackground,
          backgroundImage: _selectedImage != null 
              ? FileImage(_selectedImage!) 
              : (widget.user.logoUrl != null ? NetworkImage(widget.user.logoUrl!) as ImageProvider : null),
          child: (_selectedImage == null && widget.user.logoUrl == null) 
              ? const Icon(Icons.person, size: 60, color: Colors.white24) 
              : null,
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: CircleAvatar(
            backgroundColor: AppColors.primaryBlue,
            radius: 18,
            child: IconButton(
              icon: const Icon(Icons.camera_alt, size: 18, color: Colors.white),
              onPressed: _pickImage,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool isEmail = false, bool isPhone = false}) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      keyboardType: isEmail ? TextInputType.emailAddress : (isPhone ? TextInputType.phone : TextInputType.text),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white60),
        prefixIcon: Icon(icon, color: AppColors.primaryBlue),
        filled: true,
        fillColor: AppColors.fieldBackground,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
      validator: (value) => value!.isEmpty ? 'Field required' : null,
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _controller.updateProfile(
              name: _nameController.text,
              email: _emailController.text,
              phone: _phoneController.text,
              restaurantName: _restaurantNameController.text,
              logoFile: _selectedImage,
            );
          }
        },
        child: const Text('Save Changes', style: TextStyle(color: Colors.white, fontSize: 16)),
      ),
    );
  }
}