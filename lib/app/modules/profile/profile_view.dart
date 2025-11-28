import 'package:agri_nexus_ht/app/modules/login/login_controller.dart';
import 'package:agri_nexus_ht/app/modules/profile/edit_profile_view.dart';
import 'package:agri_nexus_ht/app/modules/profile/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileView extends StatelessWidget {
  final controller = Get.put(ProfileController());
  final loginController = Get.put(LoginController());

  ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure data is fresh
    controller.fetchAndUpdateUserProfile();

    // Colors from your theme
    final primaryColor = Theme.of(context).primaryColor;
    final scaffoldBg = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.userProfile.isEmpty) {
          return const Center(child: Text("No profile data found"));
        }

        final user = controller.userProfile;

        return SingleChildScrollView(
          child: Column(
            children: [
              // 🌟 SECTION 1: THE HEADER & AVATAR (FLAT STYLE)
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  // The Flat Background Header
                  Container(
                    height: 200, // Slightly reduced height for flat look
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      // REMOVED: BorderRadius.only(...) for flat look
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: SafeArea(
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          Text(
                            "My Profile",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // The Floating Avatar
                  Positioned(
                    bottom: -60,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: scaffoldBg,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 65,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          size: 75,
                          color: primaryColor.withOpacity(0.8),
                        ),
                        // backgroundImage: NetworkImage(user['image']),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 70), // Space for the overlapping avatar

              // 🌟 SECTION 2: NAME & EMAIL
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  user['name'] ?? 'Unknown',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87, 
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Text(
                  user['email'] ?? '',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.green.shade800,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 🌟 SECTION 3: DETAILS CARDS
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    _buildDetailTile(
                      context,
                      icon: Icons.phone_rounded,
                      title: "Phone",
                      value: user['phone'],
                    ),
                    _buildDetailTile(
                      context,
                      icon: Icons.verified_user_rounded,
                      title: "Role",
                      value: user['role'].toString().capitalizeFirst,
                    ),
                    
                    // Only show Business section if data exists
                    if (user['business_name'] != null) ...[
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Icon(Icons.business, size: 20, color: Colors.grey.shade700),
                          const SizedBox(width: 8),
                          Text(
                            "Business Details",
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20), // Slightly softer radius
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.08),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            _buildCompactRow(Icons.store, "Business", user['business_name']),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: Divider(),
                            ),
                            _buildCompactRow(Icons.receipt_long, "GST Number", user['gst_number']),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: Divider(),
                            ),
                            _buildCompactRow(Icons.language, "Website", user['company_website']),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // 🌟 SECTION 4: ACTION BUTTONS
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => Get.to(() => EditProfileView()),
                        icon: const Icon(Icons.edit_outlined, size: 20),
                        label: const Text("Edit"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          elevation: 4,
                          shadowColor: primaryColor.withOpacity(0.4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => loginController.logoutUser(),
                        icon: const Icon(Icons.logout_rounded, size: 20),
                        label: const Text("Logout"),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.redAccent,
                          side: const BorderSide(color: Colors.redAccent, width: 1.5),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        );
      }),
    );
  }

  // ✨ Helper 1: Main Detail Tile (Floating Card Style)
  Widget _buildDetailTile(BuildContext context, {required IconData icon, required String title, required dynamic value}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Theme.of(context).primaryColor),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value != null && value.toString().isNotEmpty ? value.toString() : "N/A",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.blueGrey.shade900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ✨ Helper 2: Compact Row for the Business Card
  Widget _buildCompactRow(IconData icon, String label, dynamic value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey.shade400),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              Text(
                value != null && value.toString().isNotEmpty ? value.toString() : "—",
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black87),
              ),
            ],
          ),
        ),
      ],
    );
  }
}