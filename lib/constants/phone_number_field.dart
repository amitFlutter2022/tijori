import 'package:flutter/material.dart';
import 'package:tijori/constants/app_assets.dart';
import 'package:tijori/utils/image_view.dart';

import 'app_color.dart';
import 'app_font.dart';

class PhoneNumberField extends StatelessWidget {
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;
  final FocusNode? focusNode;
  String label;
  String? hint;
  bool transparent;
  bool isRequired;

  PhoneNumberField({
    Key? key,
    this.transparent=false,
    this.isRequired=true,
    this.suffixIcon,
    this.hint,
    this.controller,
    this.label = '',
    this.validator,
    this.onChanged,
    this.textInputAction,
    this.onFieldSubmitted,
    this.focusNode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Row(
              children: [
                Text(label, style: w400_12p(color: const Color(0X33000000))),
                if (isRequired)
                  Text(" *", style: w400_12p(color: AppColor.cFA3A63)),
              ],
            ),
          ),
        Container(
          decoration: BoxDecoration(
            color: transparent
                ? Colors.transparent
                : Colors.black.withOpacity(0.03),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              // Country code selector
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/flags/ae.png', // UAE flag
                      width: 24,
                      height: 16,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: ImageView(
                            path: AppAssets.kuwaitFlag,
                            width: 24,
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    Text('+965', style: w600_14p()),
                    const SizedBox(width: 8),
                    Container(width: 1, height: 24, color: Colors.grey[300]),
                  ],
                ),
              ),
              // Phone number input
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.phone,
                  validator: validator,
                  maxLength: 8,
                  onChanged: onChanged,
                  textInputAction: textInputAction,
                  onFieldSubmitted: onFieldSubmitted,
                  focusNode: focusNode,
                  style: w600_14p(),
                  decoration: InputDecoration(
                    hintText: hint ?? '000 0000',
                    counter: Container(width: 0,height: 0,),
                    hintStyle: w600_14p(color: AppColor.c80000000),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [suffixIcon ?? Container(width: 0)],
                    ),
                    border: InputBorder.none,
                    contentPadding:
                        const EdgeInsetsDirectional.fromSTEB(16, 15, 0, 15),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
