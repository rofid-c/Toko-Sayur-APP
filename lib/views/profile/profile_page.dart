import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import 'components/profile_header.dart';
import 'components/profile_menu_options.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _supabase = Supabase.instance.client;
  Map<String, dynamic>? _profileData;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _getProfile();
  }

  Future<void> _getProfile() async {
    //
    if (!mounted) return;
    setState(() {
      _isLoading = true;
    });

    try {
      final userId = _supabase.auth.currentUser!.id;
      final data =
          await _supabase.from('profiles').select().eq('id', userId).single();
      if (!mounted) return;
      setState(() {
        _profileData = data;
      });
    } on PostgrestException catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.message;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = "An unexpected error occurred.";
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(child: Text(_errorMessage!));
    }

    // Ambil email dari user yang sedang login
    final email = _supabase.auth.currentUser!.email ?? 'No Email';
    // Ambil data lain dari tabel profiles
    final fullName = _profileData?['full_name'] ?? 'No Name';
    final imageUrl = _profileData?['images']; // Bisa null

    return Container(
      color: AppColors.cardColor,
      child: RefreshIndicator(
        onRefresh: _getProfile,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              // ✅ TAMBAHKAN BUILDER UNTUK CONTEXT YANG BENAR
              Builder(builder: (context) {
                return ProfileHeader(
                  fullName: fullName,
                  email: email,
                  imageUrl: imageUrl,
                );
              }),
              const ProfileMenuOptions(),
            ],
          ),
        ),
      ),
    );
  }
}