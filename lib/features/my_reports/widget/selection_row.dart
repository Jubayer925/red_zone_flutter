import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../assets_helper/app_fonts.dart';

class ReportFilterWidget extends StatefulWidget {
  final String selected;
  final Function(String) onChanged;

  const ReportFilterWidget({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  State<ReportFilterWidget> createState() => _ReportFilterWidgetState();
}

class _ReportFilterWidgetState extends State<ReportFilterWidget> {
  Widget _buildButton(String title) {
    return GestureDetector(
      onTap: () => widget.onChanged(title),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: ShapeDecoration(
          color: widget.selected == title
              ? const Color(0xFF33AF75)
              : Colors.transparent,
          shape: RoundedRectangleBorder(
            side: widget.selected == title
                ? BorderSide.none
                : const BorderSide(
              width: 1,
              color: Color(0xFF6B7280),
            ),
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextFontStyle.textStyle14w500c242424.copyWith(
              color: widget.selected == title
                  ? Colors.white
                  : const Color(0xff6B7280),
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _buildButton("All"),
          SizedBox(width: 12.w),
          _buildButton("Verified"),
          SizedBox(width: 12.w),
          _buildButton("Pending"),
        ],
      ),
    );
  }
}