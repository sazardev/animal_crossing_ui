import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';

/// Utilities showcase page - demonstrating all the helpful tools!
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

    return DemoScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DemoPageHeader(
            title: 'Utilities & Helpers',
            subtitle: 'Responsive helpers, validators, layouts and shadows.',
          ),
          const SizedBox(height: ACUISpacing.xl),
          ResponsiveGrid(
            minItemWidth: 400,
            maxColumns: 2,
            children: [
              _buildCard(
                theme,
                'ACUIResponsive',
                'Helps your app adapt to different screen sizes.',
                ACUIContainer(
                  color: theme.primaryColor.withValues(alpha: 0.1),
                  padding: const EdgeInsets.all(ACUISpacing.md),
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoRow(
                        'Is Mobile?',
                        isMobile ? 'Yes' : 'No',
                        theme,
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      _buildInfoRow(
                        'Is Tablet?',
                        isTablet ? 'Yes' : 'No',
                        theme,
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      _buildInfoRow(
                        'Is Desktop?',
                        isDesktop ? 'Yes' : 'No',
                        theme,
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      _buildInfoRow(
                        'Screen Width',
                        '${ACUIResponsive.width(context).toInt()}px',
                        theme,
                      ),
                    ],
                  ),
                ),
              ),
              _buildCard(
                theme,
                'ACUIValidators',
                'Validate forms with friendly error messages.',
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ACUITextField(
                      controller: _emailController,
                      placeholder: 'Enter email address...',
                      allowClear: true,
                      status: _emailError != null
                          ? ACUITextFieldStatus.error
                          : ACUITextFieldStatus.none,
                      onChanged: (value) {
                        setState(() {
                          if (value.isEmpty) {
                            _emailError = null;
                          } else if (!ACUIValidators.isValidEmail(value)) {
                            _emailError =
                                "That doesn't look like a valid email.";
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
                    ACUITextField(
                      controller: _passwordController,
                      placeholder: 'Enter password...',
                      obscureText: true,
                      allowClear: true,
                      status: _passwordError != null
                          ? ACUITextFieldStatus.error
                          : ACUITextFieldStatus.none,
                      onChanged: (value) {
                        setState(() {
                          _passwordStrength = ACUIValidators.passwordStrength(
                            value,
                          );
                          if (value.isEmpty) {
                            _passwordError = null;
                          } else if (_passwordStrength < 2) {
                            _passwordError =
                                'Password is too weak. Add numbers or symbols.';
                          } else {
                            _passwordError = null;
                          }
                        });
                      },
                    ),
                    if (_passwordController.text.isNotEmpty) ...[
                      const SizedBox(height: ACUISpacing.sm),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: ACUISpacing.xs,
                        runSpacing: ACUISpacing.xs,
                        children: [
                          Text(
                            'Strength:',
                            style: TextStyle(color: theme.textColor),
                          ),
                          ...List.generate(
                            4,
                            (index) => Container(
                              width: 36,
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
                          const SizedBox(width: ACUISpacing.xs),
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
              _buildCard(
                theme,
                'ACUILayouts',
                'Pre-built layout patterns for common scenarios.',
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Wrap(
                      spacing: ACUISpacing.sm,
                      runSpacing: ACUISpacing.sm,
                      children: [
                        ACUIChip(label: Text('Form Layout')),
                        ACUIChip(label: Text('Card Grid')),
                        ACUIChip(label: Text('Sectioned List')),
                        ACUIChip(label: Text('Centered Content')),
                        ACUIChip(label: Text('Scrollable')),
                        ACUIChip(label: Text('Hero Header')),
                      ],
                    ),
                    const SizedBox(height: ACUISpacing.md),
                    Text(
                      'Check the Layouts section for live examples.',
                      style: TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        color: theme.textColor.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
              _buildCard(
                theme,
                'ACUIShadows',
                'Subtle shadows for when you need depth (use sparingly).',
                Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildShadowTile(
                            'Small',
                            theme,
                            ACUIShadows.sm,
                          ),
                        ),
                        const SizedBox(width: ACUISpacing.sm),
                        Expanded(
                          child: _buildShadowTile(
                            'Medium',
                            theme,
                            ACUIShadows.md,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: ACUISpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: _buildShadowTile(
                            'Large',
                            theme,
                            ACUIShadows.lg,
                          ),
                        ),
                        const SizedBox(width: ACUISpacing.sm),
                        Expanded(
                          child: _buildShadowTile(
                            'Extra Large',
                            theme,
                            ACUIShadows.xl,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: ACUISpacing.xl),
          const ACUIBanner(
            type: ACUIBannerType.info,
            message:
                'These utilities make building apps faster and easier. Check the documentation for more examples.',
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
    ACUIThemeData theme,
    String title,
    String description,
    Widget child,
  ) {
    return ACUICard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.xs),
          Text(
            description,
            style: TextStyle(color: theme.textColor.withValues(alpha: 0.7)),
          ),
          const SizedBox(height: ACUISpacing.md),
          child,
        ],
      ),
    );
  }

  Widget _buildShadowTile(
    String label,
    ACUIThemeData theme,
    List<BoxShadow> shadows,
  ) {
    return Container(
      height: 76,
      decoration: BoxDecoration(
        color: theme.surfaceColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
        boxShadow: shadows,
      ),
      alignment: Alignment.center,
      child: Text(label, style: TextStyle(color: theme.textColor)),
    );
  }

  Widget _buildInfoRow(String label, String value, ACUIThemeData theme) {
    return ACUIListTile(
      title: Text(label),
      trailing: Text(
        value,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: theme.primaryColor,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
