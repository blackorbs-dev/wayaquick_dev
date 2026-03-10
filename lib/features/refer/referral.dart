import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/colors.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/refer/referral_details.dart';

// Step 1: Create a simple controller for referral data
class ReferralController extends GetxController {
  var referralCode = ''.obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchReferralCode();
  }

  // Step 2: Fetch referral code from your endpoint
  Future<void> fetchReferralCode() async {
    try {
      isLoading.value = true;

      // Replace this with your real API call
      await Future.delayed(const Duration(seconds: 1));
      final codeFromApi = 'Th8iOIIX2KQbx13J'; // Example API response

      referralCode.value = codeFromApi;
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch referral code');
    } finally {
      isLoading.value = false;
    }
  }
}

class ReferralScreen extends StatelessWidget {
  ReferralScreen({super.key});

  final ReferralController _controller = Get.put(ReferralController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Referrals'),
        centerTitle: true,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Invite header
            Text(
              'Invite your friends and Earn',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              'Invite your friends and earn for yourself when they complete '
              'registration and start performing transactions',
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 24),

            /// Stats cards
            Row(
              children: [
                _statCard(
                  title: 'Total Earnings',
                  value: '₦0',
                ),
                const SizedBox(width: 12),
                _statCard(
                  title: 'Total Signups',
                  value: '0',
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// Referral code
            Text(
              'Referral Code',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 8),

            Obx(
              () => Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _controller.isLoading.value
                        ? const CircularProgressIndicator()
                        : Text(
                            _controller.referralCode.value,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                    IconButton(
                      icon: const Icon(Icons.copy),
                      onPressed: () {
                        if (_controller.referralCode.isEmpty) return;

                        Get.snackbar(
                          'Copied',
                          'Referral code copied to clipboard',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            /// View details button with fixed text color
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor, // button background
                  foregroundColor: Colors.white, // text color
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                onPressed: () {
                  Get.to(() => const ReferralDetailsScreen());
                },
                child: const Text('View Details'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard({required String title, required String value}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
