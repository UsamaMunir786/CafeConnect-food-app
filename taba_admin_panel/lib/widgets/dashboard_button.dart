import 'package:flutter/material.dart';
import 'package:taba_admin_panel/Constants/colors.dart';

class DashboardButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onpressed;
  const DashboardButton({
    super.key,
    required this.title,
    required this.icon,
    required this.onpressed,
    required this.isSelected,
  });
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
      child: GestureDetector(
        onTap: onpressed,
        child: Container(
          width: size.width * 0.15,
          height: size.height * 0.07,
          decoration: BoxDecoration(
            color: isSelected ? AppConstants.btn2color : Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              SizedBox(width: size.width * 0.01),
              Icon(
                icon,
                color: isSelected ? Colors.white : Colors.black,
                size: 20,
              ),
              SizedBox(width: size.width * 0.015),
              Expanded(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
