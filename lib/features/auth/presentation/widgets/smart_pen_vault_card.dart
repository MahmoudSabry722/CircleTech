import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

import '../../../../core/widgets/custom_elevated_button.dart';

class SmartPenVaultCard extends StatefulWidget {
  final bool isComingSoon;
  final VoidCallback? onUnlockVault;

  const SmartPenVaultCard({
    super.key,
    this.isComingSoon = true,
    this.onUnlockVault,
  });

  @override
  State<SmartPenVaultCard> createState() => _SmartPenVaultCardState();
}

class _SmartPenVaultCardState extends State<SmartPenVaultCard> {
  bool _isExpanded = false;

  void _handleConnectPressed() {
    if (widget.isComingSoon) return;
    setState(() {
      _isExpanded = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.all(context.w(18)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D1B30), Color(0xFF07101E)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0A1220).withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: context.w(50),
                height: context.w(50),
                decoration: BoxDecoration(
                  color: const Color(0xFF16263D),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.edit_outlined,
                  color: const Color(0xFF4CA2FF),
                  size: context.w(23),
                ),
              ),
              SizedBox(width: context.w(12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Icon(
                                Icons.auto_awesome_outlined,
                                color: const Color(0xFF4CA2FF),
                                size: context.w(13),
                              ),
                              SizedBox(width: context.w(5)),
                              Flexible(
                                child: Text(
                                  'EXCLUSIVE ACCESS',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: context.sp(10),
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF4CA2FF),
                                    letterSpacing: 1.1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (widget.isComingSoon) ...[
                          SizedBox(width: context.w(6)),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.w(8),
                              vertical: context.h(3),
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2B7FFF)
                                  .withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFF4CA2FF)
                                    .withValues(alpha: 0.45),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              'SOON',
                              style: TextStyle(
                                fontSize: context.sp(9),
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF70B5FF),
                                letterSpacing: 1.0,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: context.h(6)),
                    Text(
                      'Smart Pen Vault',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: context.sp(17.5),
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: context.h(4)),
                    Text(
                      'Your private, hardware-linked workspace',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: context.sp(12.5),
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF94A3B8).withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: context.h(18)),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 300),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: Opacity(
              opacity: widget.isComingSoon ? 0.55 : 1.0,
              child: CustomElevatedButton(
                text: widget.isComingSoon
                    ? 'Connect smart pen (Soon)'
                    : 'Connect smart pen',
                height: context.h(52).clamp(48.0, 58.0),
                borderRadius: 16,
                suffixIcon: widget.isComingSoon
                    ? Icons.lock_clock_outlined
                    : Icons.arrow_forward_rounded,
                onPressed: widget.isComingSoon ? null : _handleConnectPressed,
              ),
            ),
            secondChild: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _VaultInputField(
                        label: 'Pen ID',
                        hintText: 'CircleTech-2480',
                        prefixIcon: Icons.person_outline_rounded,
                        enabled: !widget.isComingSoon,
                      ),
                    ),
                    SizedBox(width: context.w(10)),
                    Expanded(
                      child: _VaultInputField(
                        label: 'Vault password',
                        hintText: '••••••••',
                        prefixIcon: Icons.lock_outline_rounded,
                        isPassword: true,
                        enabled: !widget.isComingSoon,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.h(16)),
                CustomElevatedButton(
                  text: 'Unlock my vault',
                  height: context.h(52).clamp(48.0, 58.0),
                  borderRadius: 16,
                  suffixIcon: Icons.arrow_forward_rounded,
                  onPressed: widget.onUnlockVault ?? () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VaultInputField extends StatelessWidget {
  final String label;
  final String hintText;
  final IconData prefixIcon;
  final bool isPassword;
  final bool enabled;

  const _VaultInputField({
    required this.label,
    required this.hintText,
    required this.prefixIcon,
    this.isPassword = false,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: context.sp(11.5),
            fontWeight: FontWeight.w500,
            color: const Color(0xFF94A3B8),
          ),
        ),
        SizedBox(height: context.h(7)),
        Container(
          height: context.h(46).clamp(42.0, 52.0),
          padding: EdgeInsets.symmetric(horizontal: context.w(10)),
          decoration: BoxDecoration(
            color: const Color(0xFF132238),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                prefixIcon,
                color: const Color(0xFF94A3B8),
                size: context.w(15.5),
              ),
              SizedBox(width: context.w(7)),
              Expanded(
                child: TextField(
                  enabled: enabled,
                  obscureText: isPassword,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: context.sp(12.5),
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: TextStyle(
                      color: Colors.white70,
                      fontSize: context.sp(12.5),
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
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