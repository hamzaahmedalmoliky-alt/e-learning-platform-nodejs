import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsController settingsController = Get.put(SettingsController());

    return Scaffold(
      appBar: AppBar(
        title: Text('settings'.tr),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Text(
                  '${'theme'.tr}:',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 15),
                Obx(() => Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => settingsController.toggleTheme(false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          decoration: BoxDecoration(
                            color: !settingsController.isDarkMode.value
                                ? const Color(0xFFFF8A8A)
                                : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.light_mode,
                                color: !settingsController.isDarkMode.value
                                    ? Colors.white
                                    : Colors.grey,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'light_mode'.tr,
                                style: TextStyle(
                                  color: !settingsController.isDarkMode.value
                                      ? Colors.white
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => settingsController.toggleTheme(true),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          decoration: BoxDecoration(
                            color: settingsController.isDarkMode.value
                                ? const Color(0xFFD95B8A)
                                : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.dark_mode,
                                color: settingsController.isDarkMode.value
                                    ? Colors.white
                                    : Colors.grey,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'dark_mode'.tr,
                                style: TextStyle(
                                  color: settingsController.isDarkMode.value
                                      ? Colors.white
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
                const SizedBox(height: 30),
                Text(
                  '${'language'.tr}:',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 15),
                Obx(() => Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => settingsController.changeLanguage('ar'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          decoration: BoxDecoration(
                            color: settingsController.currentLanguage.value == 'ar'
                                ? const Color(0xFFFF8A8A)
                                : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Center(
                            child: Text(
                              'arabic'.tr,
                              style: TextStyle(
                                color: settingsController.currentLanguage.value == 'ar'
                                    ? Colors.white
                                    : Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => settingsController.changeLanguage('en'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          decoration: BoxDecoration(
                            color: settingsController.currentLanguage.value == 'en'
                                ? const Color(0xFFFF8A8A)
                                : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Center(
                            child: Text(
                              'english'.tr,
                              style: TextStyle(
                                color: settingsController.currentLanguage.value == 'en'
                                    ? Colors.white
                                    : Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}