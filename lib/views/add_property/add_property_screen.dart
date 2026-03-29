import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/l10n.dart';
import '../../core/widgets/premium_card.dart';
import '../../models/property_model.dart';
import '../../providers/property_provider.dart';
import '../../services/mock_data_service.dart';
import 'widgets/add_property_steps.dart';

class AddPropertyScreen extends StatefulWidget {
  const AddPropertyScreen({super.key});

  @override
  State<AddPropertyScreen> createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String purpose = 'sale';
  String propertyType = 'apartment';
  String? _selectedImagePath;
  final List<String> _galleryPaths = [];

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _cityController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget sectionTitle(String title, String subtitle) => Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 16),
      child: Row(
        children: [
          const Icon(Icons.circle_outlined, size: 16, color: AppColors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.createListing),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
        children: [
          sectionTitle(
            context.l10n.basicInformation,
            context.l10n.startWithDetails,
          ),
          PremiumCard(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _fieldLabel(context.l10n.propertyTitle),
                TextField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    hintText: context.l10n.egModernPenthouse,
                  ),
                ),
                const SizedBox(height: 10),
                _fieldLabel(context.l10n.purpose),
                Row(
                  children: [
                    Expanded(
                      child: _segment(
                        text: context.l10n.forSale,
                        selected: purpose == 'sale',
                        onTap: () => setState(() => purpose = 'sale'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _segment(
                        text: context.l10n.forRent,
                        selected: purpose == 'rent',
                        onTap: () => setState(() => purpose = 'rent'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _fieldLabel(context.l10n.propertyType),
                Row(
                  children: [
                    Expanded(
                      child: _typeCard(
                        icon: Icons.apartment_outlined,
                        text: context.l10n.apartment,
                        selected: propertyType == 'apartment',
                        onTap: () => setState(() => propertyType = 'apartment'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _typeCard(
                        icon: Icons.villa_outlined,
                        text: context.l10n.villa,
                        selected: propertyType == 'villa',
                        onTap: () => setState(() => propertyType = 'villa'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _typeCard(
                        icon: Icons.business_outlined,
                        text: context.l10n.office,
                        selected: propertyType == 'office',
                        onTap: () => setState(() => propertyType = 'office'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _fieldLabel(context.l10n.price),
                TextField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(hintText: '\$ 0.00'),
                ),
              ],
            ),
          ),

          sectionTitle(
            context.l10n.locationDetails,
            context.l10n.whereIsProperty,
          ),
          PremiumCard(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _fieldLabel(context.l10n.cityArea),
                TextField(
                  controller: _cityController,
                  decoration: InputDecoration(
                    hintText: context.l10n.searchCityOrArea,
                  ),
                ),
                const SizedBox(height: 10),
                _fieldLabel(context.l10n.streetAddress),
                TextField(
                  decoration: InputDecoration(
                    hintText: context.l10n.streetAddressHint,
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Stack(
                    children: [
                      Image.network(
                        'https://images.unsplash.com/photo-1484154218962-a197022b5858?w=1200',
                        height: 96,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        right: 10,
                        bottom: 10,
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            minimumSize: const Size(80, 30),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                          ),
                          child: Text(
                            context.l10n.adjustPin,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          sectionTitle(context.l10n.photosMedia, context.l10n.addBestPhotos),
          PremiumCard(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: const [
                    StepDot(active: true),
                    StepLine(),
                    StepDot(active: true),
                    StepLine(),
                    StepDot(active: false),
                    StepLine(),
                    StepDot(active: false),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    ..._buildGalleryThumbs(),
                    Expanded(
                      child: InkWell(
                        onTap: _pickImages,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          height: 54,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F6FA),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Icon(Icons.add_rounded),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _miniBtn(
                        icon: Icons.photo_camera_outlined,
                        text: context.l10n.addPhotos,
                        onTap: _pickImages,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _miniBtn(
                        icon: Icons.videocam_outlined,
                        text: context.l10n.addVideo,
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          sectionTitle(
            context.l10n.detailedSpecs,
            context.l10n.sizeRoomsAmenities,
          ),
          PremiumCard(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _specTwoCol(
                  context.l10n.areaSqFt,
                  '1,200',
                  context.l10n.bedrooms,
                  '3',
                ),
                const SizedBox(height: 8),
                _specTwoCol(
                  context.l10n.bathrooms,
                  '2',
                  context.l10n.floorNo,
                  '5',
                ),
                const SizedBox(height: 10),
                _fieldLabel(context.l10n.amenities),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _checkChip(context.l10n.freeWifi),
                    _checkChip(context.l10n.parking),
                    _checkChip(context.l10n.pool),
                    _checkChip(context.l10n.smartHome),
                  ],
                ),
                const SizedBox(height: 10),
                _fieldLabel(context.l10n.description),
                TextField(
                  controller: _descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: context.l10n.describePropertyHint,
                  ),
                ),
              ],
            ),
          ),

          sectionTitle(
            context.l10n.contactInformation,
            context.l10n.whoWillBuyersContact,
          ),
          PremiumCard(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _fieldLabel(context.l10n.fullName),
                TextField(
                  decoration: InputDecoration(hintText: context.l10n.johnDoe),
                ),
                const SizedBox(height: 10),
                _fieldLabel(context.l10n.phoneNumber),
                const TextField(
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(hintText: '+1 234 567 890'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.chat, size: 16, color: AppColors.primary),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        context.l10n.enableWhatsapp,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        child: Text(context.l10n.preview),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _publishProperty,
                        child: Text(context.l10n.publishProperty),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _fieldLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
    ),
  );

  Widget _segment({
    required String text,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary.withValues(alpha: 0.13)
              : const Color(0xFFF3F6FA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: selected ? AppColors.primary : Colors.black54,
          ),
        ),
      ),
    );
  }

  Widget _typeCard({
    required IconData icon,
    required String text,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 72,
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary.withValues(alpha: 0.1)
              : const Color(0xFFF3F6FA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 19,
              color: selected ? AppColors.primary : Colors.black54,
            ),
            const SizedBox(height: 4),
            Text(
              text,
              style: TextStyle(
                fontSize: 11,
                color: selected ? AppColors.primary : Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _photoThumb(String image) => ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: image.startsWith('http')
        ? Image.network(image, width: 54, height: 54, fit: BoxFit.cover)
        : Image.file(File(image), width: 54, height: 54, fit: BoxFit.cover),
  );

  Widget _miniBtn({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: Colors.black54),
            const SizedBox(width: 6),
            Text(text, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildGalleryThumbs() {
    final images = _galleryPaths.take(3).toList();
    if (images.isEmpty) {
      images.addAll([
        'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=600',
        'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=600',
        'https://images.unsplash.com/photo-1600566753086-00f18fb6b3ea?w=600',
      ]);
    }

    return images
        .map(
          (e) => Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _photoThumb(e),
          ),
        )
        .toList();
  }

  Future<void> _pickImages() async {
    try {
      final picked = await _picker.pickMultiImage();
      if (picked.isEmpty) {
        return;
      }

      setState(() {
        _galleryPaths
          ..clear()
          ..addAll(picked.map((e) => e.path));
        _selectedImagePath = _galleryPaths.first;
      });
    } on PlatformException {
      // Some Android builds fail on multi-image channel, fallback to single pick.
      try {
        final single = await _picker.pickImage(source: ImageSource.gallery);
        if (single == null) {
          return;
        }
        setState(() {
          _galleryPaths
            ..clear()
            ..add(single.path);
          _selectedImagePath = single.path;
        });
      } on PlatformException {
        if (!mounted) {
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Image picker not ready. Please do full restart.'),
          ),
        );
      }
    } on MissingPluginException {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please stop app and run again to enable image picker'),
        ),
      );
    }
  }

  void _publishProperty() {
    final title = _titleController.text.trim();
    final location = _cityController.text.trim();
    final description = _descriptionController.text.trim();
    final price = double.tryParse(_priceController.text.trim()) ?? 0;

    if (title.isEmpty || location.isEmpty || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill title, location and price')),
      );
      return;
    }

    final fallbackImage =
        'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=1200';
    final imagePath = _selectedImagePath ?? fallbackImage;
    final gallery = _galleryPaths.isNotEmpty ? _galleryPaths : [imagePath];

    final property = PropertyModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      location: location,
      price: price,
      type: propertyType,
      purpose: purpose == 'rent' ? 'Rent' : 'Sale',
      bedrooms: 3,
      bathrooms: 2,
      area: 1200,
      rating: 4.7,
      imageUrl: imagePath,
      gallery: gallery,
      description: description.isEmpty ? 'No description' : description,
      owner: MockDataService.currentUser,
      isFeatured: false,
    );

    context.read<PropertyProvider>().addProperty(property);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Property published successfully')),
    );
    Navigator.pushReplacementNamed(context, AppRoutes.myProperties);
  }

  Widget _specTwoCol(
    String leftTitle,
    String leftHint,
    String rightTitle,
    String rightHint,
  ) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              labelText: leftTitle,
              hintText: leftHint,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              labelText: rightTitle,
              hintText: rightHint,
            ),
          ),
        ),
      ],
    );
  }

  Widget _checkChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F6FA),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.check_box_outline_blank_rounded,
            size: 16,
            color: Colors.black54,
          ),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
