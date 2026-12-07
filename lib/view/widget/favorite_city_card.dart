import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class FavoriteCityCard extends StatelessWidget {
  final String city;
  final String temperature;
  final String location;
  final String weatherIcon;

  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onLocationEdit;

  const FavoriteCityCard({
    super.key,
    required this.city,
    required this.temperature,
    required this.location,
    required this.weatherIcon,
    required this.onEdit,
    required this.onDelete,
    required this.onLocationEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          // Weather Icon
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.weatherIconBlueColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Image.asset(
              weatherIcon,
              height: 28,
              width: 28,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(width: 14),

          // City Information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "$city $temperature°",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.LoginScreenPrimaryText,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                Row(
                  children: [
                    GestureDetector(
                      onTap: onLocationEdit,
                      child: const Icon(
                        Icons.edit,
                        size: 12,
                        color: AppColors.LoginScreenSecondaryText,
                      ),
                    ),

                    const SizedBox(width: 2.5),

                    Expanded(
                      child: Text(
                        '"$location"',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.LoginScreenPrimaryText,
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Edit Button
          Container(
            decoration: BoxDecoration(
              color: AppColors.weatherIconBlueColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: IconButton(
              onPressed: onEdit,
              constraints: const BoxConstraints(
                minWidth: 30,
                minHeight: 30,
              ),
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.edit_outlined,
                size: 18,
                color: AppColors.LoginScreenIconBg,
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Delete Button
          Container(
            decoration: BoxDecoration(
              color: AppColors.deleteIconBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: IconButton(
              onPressed: onDelete,
              constraints: const BoxConstraints(
                minWidth: 30,
                minHeight: 30,
              ),
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.delete_outlined,
                size: 18,
                color: AppColors.deleteIcon,
              ),
            ),
          ),
        ],
      ),
    );
  }
}