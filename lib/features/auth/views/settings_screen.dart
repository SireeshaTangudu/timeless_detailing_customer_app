import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:timeless_detailing_customer_app/core/theme/app_theme.dart';
import 'package:timeless_detailing_customer_app/core/theme/app_typography.dart';
import 'package:timeless_detailing_customer_app/core/widgets/custom_app_bar.dart';
import 'package:timeless_detailing_customer_app/core/config/app_config.dart';
import 'package:timeless_detailing_customer_app/features/auth/controllers/auth_controller.dart';
import 'package:timeless_detailing_customer_app/features/auth/views/login_screen.dart';
import 'package:timeless_detailing_customer_app/core/widgets/custom_loader.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  void _showLogoutConfirmationSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: const Color(0xFF16161A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              left: 24,
              right: 24,
              top: 24,
            ),
            child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 24),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFC4913F),
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Logout',
                style: AppTypography.canela(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Are you sure you want to logout of the app?',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: const Color(0xFFD1D1D1),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    final navigator = Navigator.of(
                      context,
                      rootNavigator: true,
                    );
                    final auth = Provider.of<AuthController>(
                      context,
                      listen: false,
                    );
                    auth.logout();

                    navigator.pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Logout',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
  }

  void _showChangePasswordSheet() {
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    bool isSubmitting = false;
    bool obscureOld = true;
    bool obscureNew = true;
    bool obscureConfirm = true;

    String? oldPwdError;
    String? newPwdError;
    String? confirmPwdError;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: const Color(0xFF16161A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                  left: 24,
                  right: 24,
                  top: 24,
                ),
                child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Change Password',
                          style: AppTypography.canela(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primary,
                          ),
                        ),
                        GestureDetector(
                          onTap: isSubmitting
                              ? null
                              : () => Navigator.pop(context),
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFC4913F),
                            ),
                            child: const Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Current Password',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFFD1D1D1),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: oldPasswordController,
                      obscureText: obscureOld,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                      onChanged: (val) {
                        if (oldPwdError != null) {
                          setSheetState(() => oldPwdError = null);
                        }
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF24242A),
                        hintText: 'Enter current password',
                        hintStyle: GoogleFonts.inter(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: oldPwdError != null
                              ? const BorderSide(
                                  color: Color(0xFFEF5350),
                                  width: 1.2,
                                )
                              : BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: oldPwdError != null
                              ? const BorderSide(
                                  color: Color(0xFFEF5350),
                                  width: 1.2,
                                )
                              : BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: oldPwdError != null
                              ? const BorderSide(
                                  color: Color(0xFFEF5350),
                                  width: 1.5,
                                )
                              : const BorderSide(
                                  color: Color(0xFFC4913F),
                                  width: 1.2,
                                ),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureOld
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: const Color(0xFFC4913F),
                            size: 20,
                          ),
                          onPressed: () =>
                              setSheetState(() => obscureOld = !obscureOld),
                        ),
                      ),
                    ),
                    if (oldPwdError != null) ...[
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2.0),
                            child: Icon(
                              Icons.error_outline,
                              size: 14,
                              color: Color(0xFFEF5350),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              oldPwdError!,
                              style: GoogleFonts.inter(
                                color: const Color(0xFFEF5350),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 14),
                    Text(
                      'New Password',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFFD1D1D1),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: newPasswordController,
                      obscureText: obscureNew,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                      onChanged: (val) {
                        setSheetState(() {
                          if (val.length >= 6) {
                            newPwdError = null;
                          }
                          if (confirmPasswordController.text.isNotEmpty) {
                            confirmPwdError =
                                (confirmPasswordController.text != val)
                                    ? 'New password and confirm password do not match'
                                    : null;
                          }
                        });
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF24242A),
                        hintText: 'Enter new password',
                        hintStyle: GoogleFonts.inter(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: newPwdError != null
                              ? const BorderSide(
                                  color: Color(0xFFEF5350),
                                  width: 1.2,
                                )
                              : BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: newPwdError != null
                              ? const BorderSide(
                                  color: Color(0xFFEF5350),
                                  width: 1.2,
                                )
                              : BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: newPwdError != null
                              ? const BorderSide(
                                  color: Color(0xFFEF5350),
                                  width: 1.5,
                                )
                              : const BorderSide(
                                  color: Color(0xFFC4913F),
                                  width: 1.2,
                                ),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureNew
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: const Color(0xFFC4913F),
                            size: 20,
                          ),
                          onPressed: () =>
                              setSheetState(() => obscureNew = !obscureNew),
                        ),
                      ),
                    ),
                    if (newPwdError != null) ...[
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2.0),
                            child: Icon(
                              Icons.error_outline,
                              size: 14,
                              color: Color(0xFFEF5350),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              newPwdError!,
                              style: GoogleFonts.inter(
                                color: const Color(0xFFEF5350),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 14),
                    Text(
                      'Confirm New Password',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFFD1D1D1),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: confirmPasswordController,
                      obscureText: obscureConfirm,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                      onChanged: (val) {
                        setSheetState(() {
                          if (val != newPasswordController.text) {
                            confirmPwdError =
                                'New password and confirm password do not match';
                          } else {
                            confirmPwdError = null;
                          }
                        });
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF24242A),
                        hintText: 'Confirm new password',
                        hintStyle: GoogleFonts.inter(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: confirmPwdError != null
                              ? const BorderSide(
                                  color: Color(0xFFEF5350),
                                  width: 1.2,
                                )
                              : BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: confirmPwdError != null
                              ? const BorderSide(
                                  color: Color(0xFFEF5350),
                                  width: 1.2,
                                )
                              : BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: confirmPwdError != null
                              ? const BorderSide(
                                  color: Color(0xFFEF5350),
                                  width: 1.5,
                                )
                              : const BorderSide(
                                  color: Color(0xFFC4913F),
                                  width: 1.2,
                                ),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureConfirm
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: const Color(0xFFC4913F),
                            size: 20,
                          ),
                          onPressed: () => setSheetState(
                            () => obscureConfirm = !obscureConfirm,
                          ),
                        ),
                      ),
                    ),
                    if (confirmPwdError != null) ...[
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2.0),
                            child: Icon(
                              Icons.error_outline,
                              size: 14,
                              color: Color(0xFFEF5350),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              confirmPwdError!,
                              style: GoogleFonts.inter(
                                color: const Color(0xFFEF5350),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: isSubmitting
                            ? null
                            : () async {
                                final oldPwd = oldPasswordController.text;
                                final newPwd = newPasswordController.text;
                                final confirmPwd =
                                    confirmPasswordController.text;

                                setSheetState(() {
                                  if (oldPwd.isEmpty) {
                                    oldPwdError =
                                        'Current password is required';
                                  } else {
                                    oldPwdError = null;
                                  }

                                  if (newPwd.isEmpty) {
                                    newPwdError = 'New password is required';
                                  } else if (newPwd.length < 6) {
                                    newPwdError =
                                        'Password must be at least 6 characters';
                                  } else if (newPwd == oldPwd) {
                                    newPwdError =
                                        'New password cannot be the same as current password';
                                  } else {
                                    newPwdError = null;
                                  }

                                  if (confirmPwd.isEmpty) {
                                    confirmPwdError =
                                        'Please confirm new password';
                                  } else if (newPwd != confirmPwd) {
                                    confirmPwdError =
                                        'New password and confirm password do not match';
                                  } else {
                                    confirmPwdError = null;
                                  }
                                });

                                final messenger = ScaffoldMessenger.of(context);

                                if (oldPwdError != null ||
                                    newPwdError != null ||
                                    confirmPwdError != null) {
                                  final firstError = confirmPwdError ??
                                      newPwdError ??
                                      oldPwdError ??
                                      'Please fill in all fields correctly';
                                  messenger.showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        firstError,
                                        style: GoogleFonts.inter(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      backgroundColor: AppTheme.error,
                                      duration: const Duration(seconds: 3),
                                    ),
                                  );
                                  return;
                                }

                                setSheetState(() => isSubmitting = true);
                                final navigator = Navigator.of(
                                  context,
                                  rootNavigator: true,
                                );
                                final auth = Provider.of<AuthController>(
                                  context,
                                  listen: false,
                                );

                                final success = await auth.changePassword(
                                  oldPassword: oldPwd,
                                  newPassword: newPwd,
                                );

                                if (success) {
                                  auth.logout();

                                  navigator.pushAndRemoveUntil(
                                    MaterialPageRoute(
                                      builder: (context) => const LoginScreen(),
                                    ),
                                    (route) => false,
                                  );

                                  messenger.showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Password changed successfully. Please log in with your new password.',
                                        style: GoogleFonts.inter(
                                          color: Colors.white,
                                        ),
                                      ),
                                      backgroundColor: AppTheme.primary,
                                      duration: const Duration(seconds: 4),
                                    ),
                                  );
                                } else {
                                  setSheetState(() {
                                    isSubmitting = false;
                                    final err = (auth.errorMessage ?? '')
                                        .toLowerCase();
                                    if (err.contains('current') ||
                                        err.contains('old') ||
                                        err.contains('incorrect') ||
                                        err.contains('denied') ||
                                        err.contains('invalid')) {
                                      oldPwdError =
                                          'Incorrect current password. Please try again.';
                                    } else {
                                      oldPwdError = auth.errorMessage ??
                                          'Incorrect current password. Please try again.';
                                    }
                                  });
                                  messenger.showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        auth.errorMessage ??
                                            'Failed to change password. Please verify your current password.',
                                        style: GoogleFonts.inter(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      backgroundColor: AppTheme.error,
                                      duration: const Duration(seconds: 4),
                                    ),
                                  );
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          disabledBackgroundColor: AppTheme.primary.withValues(
                            alpha: 0.5,
                          ),
                        ),
                        child: isSubmitting
                            ? const FourRotatingDotsLoader(
                                size: 20,
                                color: Colors.white,
                              )
                            : Text(
                                'Update Password',
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
      },
    );
  }

  void _showDeleteProfilePictureSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: const Color(0xFF16161A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        bool isClearing = false;
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                  left: 24,
                  right: 24,
                  top: 24,
                ),
                child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 24),
                      GestureDetector(
                        onTap: isClearing ? null : () => Navigator.pop(context),
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFC4913F),
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Remove Profile Picture',
                    style: AppTypography.canela(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your profile picture will be removed from your account.',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: const Color(0xFFD1D1D1),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: isClearing
                          ? null
                          : () async {
                              setSheetState(() => isClearing = true);
                              final auth = Provider.of<AuthController>(
                                context,
                                listen: false,
                              );
                              final success = await auth.clearProfilePicture();

                              if (!context.mounted) return;
                              Navigator.pop(context);

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    success
                                        ? 'Profile picture removed.'
                                        : auth.errorMessage ??
                                              'Failed to remove profile picture.',
                                    style: GoogleFonts.inter(
                                      color: Colors.white,
                                    ),
                                  ),
                                  backgroundColor: success
                                      ? AppTheme.primary
                                      : AppTheme.error,
                                ),
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        disabledBackgroundColor: AppTheme.primary.withValues(
                          alpha: 0.5,
                        ),
                      ),
                      child: isClearing
                          ? const FourRotatingDotsLoader(
                              size: 20,
                              color: Colors.white,
                            )
                          : Text(
                              'Remove Picture',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: TextButton(
                      onPressed: isClearing
                          ? null
                          : () => Navigator.pop(context),
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFD1D1D1),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

  void _showDeleteAccountSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: const Color(0xFF16161A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        bool isDeleting = false;
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                  left: 24,
                  right: 24,
                  top: 24,
                ),
                child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 24),
                      GestureDetector(
                        onTap: isDeleting ? null : () => Navigator.pop(context),
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFC4913F),
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Delete Account',
                    style: AppTypography.canela(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.error,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This action is permanent and cannot be undone. All your profile data, bookings, and loyalty points will be removed.',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: const Color(0xFFD1D1D1),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        size: 18,
                        color: Color(0xFFC4913F),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'If you only need a break, consider logging out instead.',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: const Color(0xFFC4913F),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: isDeleting
                          ? null
                          : () async {
                              setSheetState(() => isDeleting = true);
                              final auth = Provider.of<AuthController>(
                                context,
                                listen: false,
                              );
                              final success = await auth.deleteAccount();

                              if (!context.mounted) return;
                              Navigator.pop(context);

                              if (success) {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const LoginScreen(),
                                  ),
                                  (route) => false,
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Account deleted. We\u2019re sorry to see you go.',
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                      ),
                                    ),
                                    backgroundColor: AppTheme.primary,
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      auth.errorMessage ??
                                          'Failed to delete account. Please try again or contact support.',
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                      ),
                                    ),
                                    backgroundColor: AppTheme.error,
                                    duration: const Duration(seconds: 5),
                                  ),
                                );
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.error,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        disabledBackgroundColor: AppTheme.error.withValues(
                          alpha: 0.5,
                        ),
                      ),
                      child: isDeleting
                          ? const FourRotatingDotsLoader(
                              size: 20,
                              color: Colors.white,
                            )
                          : Text(
                              'Delete My Account',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: TextButton(
                      onPressed: isDeleting
                          ? null
                          : () => Navigator.pop(context),
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFD1D1D1),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
  }

  Future<void> _launchLegalUrl(String url) async {
    try {
      final Uri uri = Uri.parse(url);
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open external browser link.'),
              backgroundColor: AppTheme.primary,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open link: $e'),
            backgroundColor: AppTheme.error,
          ),
        );
      }
    }
  }

  Widget _buildSettingsTile({
    required String title,
    required IconData icon,
    Color? color,
    required VoidCallback onTap,
    bool isExternal = false,
  }) {
    return _BlurSettingsTile(
      title: title,
      icon: icon,
      color: color,
      onTap: onTap,
      isExternal: isExternal,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(
              title: 'Settings',
              subtitle: 'Manage your preferences',
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                children: [
                  Text(
                    'Account',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF8E8E93),
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  _buildSettingsTile(
                    title: 'Change Password',
                    icon: Icons.lock_outline_rounded,
                    onTap: _showChangePasswordSheet,
                  ),
                  const Divider(color: Color(0xFFF0EDE6), height: 1),
                  _buildSettingsTile(
                    title: 'Remove Profile Picture',
                    icon: Icons.person_remove_alt_1_outlined,
                    onTap: _showDeleteProfilePictureSheet,
                  ),
                  const Divider(color: Color(0xFFF0EDE6), height: 1),
                  _buildSettingsTile(
                    title: 'Logout',
                    icon: Icons.logout_rounded,
                    onTap: _showLogoutConfirmationSheet,
                  ),
                  const Divider(color: Color(0xFFF0EDE6), height: 1),
                  _buildSettingsTile(
                    title: 'Delete Account',
                    icon: Icons.delete_outline_rounded,
                    color: AppTheme.error,
                    onTap: _showDeleteAccountSheet,
                  ),
                  const Divider(color: Color(0xFFF0EDE6), height: 1),
                  const SizedBox(height: 32),
                  Text(
                    'Legal',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF8E8E93),
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  _buildSettingsTile(
                    title: 'Privacy Policy',
                    icon: Icons.privacy_tip_outlined,
                    isExternal: true,
                    onTap: () =>
                        _launchLegalUrl(AppConfig.instance.privacyPolicyUrl),
                  ),
                  const Divider(color: Color(0xFFF0EDE6), height: 1),
                  _buildSettingsTile(
                    title: 'Terms and Conditions',
                    icon: Icons.article_outlined,
                    isExternal: true,
                    onTap: () => _launchLegalUrl(AppConfig.instance.termsUrl),
                  ),
                  // const Divider(color: Color(0xFFF0EDE6), height: 1),
                  // _buildSettingsTile(
                  //   title: 'POPIA Compliance',
                  //   icon: Icons.verified_user_outlined,
                  //   isExternal: true,
                  //   onTap: () => _launchLegalUrl(AppConfig.instance.popiaUrl),
                  // ),
                  // const Divider(color: Color(0xFFF0EDE6), height: 1),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BlurSettingsTile extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color? color;
  final VoidCallback onTap;
  final bool isExternal;

  const _BlurSettingsTile({
    required this.title,
    required this.icon,
    this.color,
    required this.onTap,
    this.isExternal = false,
  });

  @override
  State<_BlurSettingsTile> createState() => _BlurSettingsTileState();
}

class _BlurSettingsTileState extends State<_BlurSettingsTile> {
  bool _isPressed = false;

  void _onTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
  }

  void _onTapUp(TapUpDetails details) async {
    // Keep frosted blur tactile action visible briefly before invoking onTap
    await Future.delayed(const Duration(milliseconds: 140));
    if (mounted) {
      setState(() => _isPressed = false);
    }
    widget.onTap();
  }

  void _onTapCancel() {
    if (mounted) {
      setState(() => _isPressed = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tileColor = widget.color ?? const Color(0xFF1C1C1E);
    final accentColor = widget.color ?? AppTheme.primary;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedScale(
        scale: _isPressed ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            children: [
              if (_isPressed)
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: accentColor.withValues(alpha: 0.35),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: accentColor.withValues(alpha: 0.15),
                            blurRadius: 8,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 16.0,
                  horizontal: 6.0,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(widget.icon, size: 18, color: accentColor),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        widget.title,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: tileColor,
                        ),
                      ),
                    ),
                    Icon(
                      widget.isExternal
                          ? Icons.open_in_new_rounded
                          : Icons.chevron_right,
                      size: widget.isExternal ? 18 : 20,
                      color: widget.isExternal
                          ? AppTheme.primary
                          : const Color(0xFF8E8E93),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
