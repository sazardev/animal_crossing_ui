import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

/// 🛠️ Utilities showcase page - demonstrating all the helpful tools!
class UtilitiesPage extends StatefulWidget {
  const UtilitiesPage({super.key});

  @override
  State<UtilitiesPage> createState() => _UtilitiesPageState();
}

class _UtilitiesPageState extends State<UtilitiesPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _emailError;
  String? _passwordError;
  int _passwordStrength = 0;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final isMobile = ACUIResponsive.isMobile(context);
    final isTablet = ACUIResponsive.isTablet(context);
    final isDesktop = ACUIResponsive.isDesktop(context);

    return SingleChildScrollView(
      padding: ACUIResponsive.padding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'Utilities & Helpers 🛠️',
            style: TextStyle(
              fontSize: ACUIResponsive.value(
                context: context,
                mobile: 24.0,
                tablet: 28.0,
                desktop: 32.0,
              ),
              fontWeight: FontWeight.bold,
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.xs),
          Text(
            'Powerful tools to make development easier!',
            style: TextStyle(
              fontSize: 16,
              color: theme.textColor.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: ACUISpacing.xl),

          // Responsive Helper Section
          ACUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('📏', style: TextStyle(fontSize: 24)),
                    const SizedBox(width: ACUISpacing.sm),
                    Text(
                      'ACUIResponsive',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: theme.textColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ACUISpacing.md),
                Text(
                  'Helps your app adapt to different screen sizes!',
                  style: TextStyle(color: theme.textColor.withValues(alpha: 0.7)),
                ),
                const SizedBox(height: ACUISpacing.md),
                ACUIContainer(
                  color: theme.primaryColor.withValues(alpha: 0.1),
                  padding: const EdgeInsets.all(ACUISpacing.md),
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoRow(
                        '📱 Is Mobile?',
                        isMobile ? 'Yes! 📱' : 'Nope',
                        theme,
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      _buildInfoRow(
                        '📔 Is Tablet?',
                        isTablet ? 'Yes! 📔' : 'Nope',
                        theme,
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      _buildInfoRow(
                        '🖥️ Is Desktop?',
                        isDesktop ? 'Yes! 🖥️' : 'Nope',
                        theme,
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      _buildInfoRow(
                        '📐 Screen Width',
                        '${ACUIResponsive.width(context).toInt()}px',
                        theme,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: ACUISpacing.lg),

          // Validators Section
          ACUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('✅', style: TextStyle(fontSize: 24)),
                    const SizedBox(width: ACUISpacing.sm),
                    Text(
                      'ACUIValidators',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: theme.textColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ACUISpacing.md),
                Text(
                  'Validate forms with friendly error messages!',
                  style: TextStyle(color: theme.textColor.withValues(alpha: 0.7)),
                ),
                const SizedBox(height: ACUISpacing.md),

                // Email validation demo
                ACUITextField(
                  controller: _emailController,
                  placeholder: 'Enter email address...',
                  onChanged: (value) {
                    setState(() {
                      if (value.isEmpty) {
                        _emailError = null;
                      } else if (!ACUIValidators.isValidEmail(value)) {
                        _emailError =
                            'That doesn\'t look like a valid email! 🤔';
                      } else {
                        _emailError = null;
                      }
                    });
                  },
                ),
                if (_emailError != null) ...[
                  const SizedBox(height: ACUISpacing.xs),
                  Text(
                    _emailError!,
                    style: TextStyle(fontSize: 14, color: theme.errorColor),
                  ),
                ],
                const SizedBox(height: ACUISpacing.md),

                // Password validation demo
                ACUITextField(
                  controller: _passwordController,
                  placeholder: 'Enter password...',
                  obscureText: true,
                  onChanged: (value) {
                    setState(() {
                      _passwordStrength = ACUIValidators.passwordStrength(
                        value,
                      );
                      if (value.isEmpty) {
                        _passwordError = null;
                      } else if (_passwordStrength < 2) {
                        _passwordError =
                            'Password is too weak! Add numbers or symbols! ⚡';
                      } else {
                        _passwordError = null;
                      }
                    });
                  },
                ),
                if (_passwordController.text.isNotEmpty) ...[
                  const SizedBox(height: ACUISpacing.sm),
                  Row(
                    children: [
                      Text(
                        'Strength: ',
                        style: TextStyle(color: theme.textColor),
                      ),
                      ...List.generate(
                        4,
                        (index) => Container(
                          width: 40,
                          height: 8,
                          margin: const EdgeInsets.only(right: 4),
                          decoration: BoxDecoration(
                            color: index < _passwordStrength
                                ? _getPasswordStrengthColor(
                                    _passwordStrength,
                                    theme,
                                  )
                                : theme.borderColor,
                            borderRadius: BorderRadius.circular(
                              ACUIBorderRadius.sm,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: ACUISpacing.sm),
                      Text(
                        _getPasswordStrengthLabel(_passwordStrength),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: _getPasswordStrengthColor(
                            _passwordStrength,
                            theme,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                if (_passwordError != null) ...[
                  const SizedBox(height: ACUISpacing.xs),
                  Text(
                    _passwordError!,
                    style: TextStyle(fontSize: 14, color: theme.errorColor),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: ACUISpacing.lg),

          // Layouts Section
          ACUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('🎨', style: TextStyle(fontSize: 24)),
                    const SizedBox(width: ACUISpacing.sm),
                    Text(
                      'ACUILayouts',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: theme.textColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ACUISpacing.md),
                Text(
                  'Pre-built layout patterns for common scenarios!',
                  style: TextStyle(color: theme.textColor.withValues(alpha: 0.7)),
                ),
                const SizedBox(height: ACUISpacing.md),
                Wrap(
                  spacing: ACUISpacing.sm,
                  runSpacing: ACUISpacing.sm,
                  children: [
                    _buildLayoutChip('📱 Form Layout', theme),
                    _buildLayoutChip('🎴 Card Grid', theme),
                    _buildLayoutChip('📋 Sectioned List', theme),
                    _buildLayoutChip('🎯 Centered Content', theme),
                    _buildLayoutChip('🌊 Scrollable', theme),
                    _buildLayoutChip('🎪 Hero Header', theme),
                  ],
                ),
                const SizedBox(height: ACUISpacing.md),
                Text(
                  'Check the code to see how to use each preset!',
                  style: TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: theme.textColor.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: ACUISpacing.lg),

          // Shadows Section
          ACUICard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('☁️', style: TextStyle(fontSize: 24)),
                    const SizedBox(width: ACUISpacing.sm),
                    Text(
                      'ACUIShadows',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: theme.textColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ACUISpacing.md),
                Text(
                  'Subtle shadows for when you need depth (use sparingly!)',
                  style: TextStyle(color: theme.textColor.withValues(alpha: 0.7)),
                ),
                const SizedBox(height: ACUISpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 80,
                        decoration: BoxDecoration(
                          color: theme.surfaceColor,
                          borderRadius: BorderRadius.circular(
                            ACUIBorderRadius.md,
                          ),
                          boxShadow: ACUIShadows.sm,
                        ),
                        child: Center(
                          child: Text(
                            'Small',
                            style: TextStyle(color: theme.textColor),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: ACUISpacing.sm),
                    Expanded(
                      child: Container(
                        height: 80,
                        decoration: BoxDecoration(
                          color: theme.surfaceColor,
                          borderRadius: BorderRadius.circular(
                            ACUIBorderRadius.md,
                          ),
                          boxShadow: ACUIShadows.md,
                        ),
                        child: Center(
                          child: Text(
                            'Medium',
                            style: TextStyle(color: theme.textColor),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ACUISpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 80,
                        decoration: BoxDecoration(
                          color: theme.surfaceColor,
                          borderRadius: BorderRadius.circular(
                            ACUIBorderRadius.md,
                          ),
                          boxShadow: ACUIShadows.lg,
                        ),
                        child: Center(
                          child: Text(
                            'Large',
                            style: TextStyle(color: theme.textColor),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: ACUISpacing.sm),
                    Expanded(
                      child: Container(
                        height: 80,
                        decoration: BoxDecoration(
                          color: theme.surfaceColor,
                          borderRadius: BorderRadius.circular(
                            ACUIBorderRadius.md,
                          ),
                          boxShadow: ACUIShadows.xl,
                        ),
                        child: Center(
                          child: Text(
                            'Extra Large',
                            style: TextStyle(color: theme.textColor),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: ACUISpacing.xl),

          // Call to action
          ACUIBanner(
            type: ACUIBannerType.info,
            message:
                'These utilities make building apps faster and easier! Check the documentation for more examples. 📚',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, ACUIThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: theme.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildLayoutChip(String label, ACUIThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ACUISpacing.md,
        vertical: ACUISpacing.xs,
      ),
      decoration: BoxDecoration(
        color: theme.primaryColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(ACUIBorderRadius.full),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: theme.primaryColor,
        ),
      ),
    );
  }

  String _getPasswordStrengthLabel(int strength) {
    switch (strength) {
      case 0:
        return 'Very Weak';
      case 1:
        return 'Weak';
      case 2:
        return 'Fair';
      case 3:
        return 'Strong';
      case 4:
        return 'Very Strong';
      default:
        return 'Unknown';
    }
  }

  Color _getPasswordStrengthColor(int strength, ACUIThemeData theme) {
    switch (strength) {
      case 0:
      case 1:
        return theme.errorColor;
      case 2:
        return theme.warningColor;
      case 3:
      case 4:
        return theme.successColor;
      default:
        return theme.borderColor;
    }
  }
}
