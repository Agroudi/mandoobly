import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: MockData.currentUser.fullName);
  late final _email = TextEditingController(text: MockData.currentUser.email);
  late final _phone =
      TextEditingController(text: MockData.currentUser.phone ?? '');
  late final _location =
      TextEditingController(text: MockData.currentUser.location);
  late final _bio = TextEditingController(text: MockData.currentUser.bio ?? '');
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _location.dispose();
    _bio.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => _saving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated.')),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Edit Profile',
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            Center(
              child: AvatarWithEdit(
                imageUrl: MockData.currentUser.avatarUrl,
                size: 104,
                onEdit: () {},
              ),
            ),
            const SizedBox(height: ForestSpacing.section),
            ForestInput(
              label: 'Full name',
              controller: _name,
              prefixIcon: Icons.person_outline_rounded,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter your name' : null,
            ),
            const SizedBox(height: ForestSpacing.lg),
            ForestInput(
              label: 'Email address',
              controller: _email,
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              validator: (v) => (v == null || !v.contains('@'))
                  ? 'Enter a valid email address'
                  : null,
            ),
            const SizedBox(height: ForestSpacing.lg),
            ForestInput(
              label: 'Phone number',
              controller: _phone,
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: ForestSpacing.lg),
            ForestInput(
              label: 'Location',
              controller: _location,
              prefixIcon: Icons.place_outlined,
            ),
            const SizedBox(height: ForestSpacing.lg),
            ForestInput(
              label: 'About you',
              controller: _bio,
              maxLines: 5,
              minLines: 3,
              helperText: 'Shown on your public profile.',
            ),
            const SizedBox(height: ForestSpacing.section),
            ForestButton(
              label: 'Save changes',
              loading: _saving,
              onPressed: _save,
            ),
            const SizedBox(height: ForestSpacing.md),
            ForestButton(
              label: 'Cancel',
              variant: ForestButtonVariant.ghost,
              onPressed: () => context.pop(),
            ),
            const SizedBox(height: ForestSpacing.xl),
          ],
        ),
      ),
    );
  }
}
