import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

class NewComponentsPage extends StatefulWidget {
  const NewComponentsPage({super.key});

  @override
  State<NewComponentsPage> createState() => _NewComponentsPageState();
}

class _NewComponentsPageState extends State<NewComponentsPage> {
  String? _selectedRadio = 'option1';
  String? _selectedDropdown = 'apple';
  final _searchController = TextEditingController();
  bool _isExpanded = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nuevos Componentes v0.4.0',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: theme.primaryColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          // Radio Buttons
          ACUISection(
            title: 'Radio Buttons',
            description: 'Selección única con estilo circular',
            content: ACUICard(
              child: Column(
                children: [
                  ACUIRadioListTile<String>(
                    value: 'option1',
                    groupValue: _selectedRadio,
                    title: const Text('Opción 1'),
                    subtitle: const Text('Primera opción disponible'),
                    onChanged: (value) {
                      setState(() => _selectedRadio = value);
                    },
                  ),
                  const SizedBox(height: ACUISpacing.sm),
                  ACUIRadioListTile<String>(
                    value: 'option2',
                    groupValue: _selectedRadio,
                    title: const Text('Opción 2'),
                    subtitle: const Text('Segunda opción disponible'),
                    onChanged: (value) {
                      setState(() => _selectedRadio = value);
                    },
                  ),
                  const SizedBox(height: ACUISpacing.sm),
                  ACUIRadioListTile<String>(
                    value: 'option3',
                    groupValue: _selectedRadio,
                    title: const Text('Opción 3'),
                    subtitle: const Text('Tercera opción disponible'),
                    onChanged: (value) {
                      setState(() => _selectedRadio = value);
                    },
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Dropdown
          ACUISection(
            title: 'Dropdown',
            description: 'Selector desplegable con overlay',
            content: ACUICard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selecciona una fruta:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: theme.textColor,
                    ),
                  ),
                  const SizedBox(height: ACUISpacing.sm),
                  ACUIDropdown<String>(
                    value: _selectedDropdown,
                    items: const [
                      ACUIDropdownItem(
                        value: 'apple',
                        child: Text('🍎 Manzana'),
                      ),
                      ACUIDropdownItem(
                        value: 'orange',
                        child: Text('🍊 Naranja'),
                      ),
                      ACUIDropdownItem(
                        value: 'peach',
                        child: Text('🍑 Durazno'),
                      ),
                      ACUIDropdownItem(
                        value: 'cherry',
                        child: Text('🍒 Cereza'),
                      ),
                      ACUIDropdownItem(value: 'pear', child: Text('🍐 Pera')),
                    ],
                    onChanged: (value) {
                      setState(() => _selectedDropdown = value);
                    },
                    hint: const Text('Selecciona una opción'),
                  ),
                  if (_selectedDropdown != null) ...[
                    const SizedBox(height: ACUISpacing.md),
                    Text(
                      'Seleccionado: $_selectedDropdown',
                      style: TextStyle(
                        fontSize: 14,
                        color: theme.textColor.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Search Bar
          ACUISection(
            title: 'Search Bar',
            description: 'Barra de búsqueda con botón clear',
            content: ACUICard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ACUISearchBar(
                    controller: _searchController,
                    placeholder: 'Buscar villagers...',
                    onChanged: (value) {
                      // Handle search
                    },
                    onSubmitted: (value) {
                      showACUISnackbar(
                        context: context,
                        message: 'Buscando: $value',
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Loading Animations
          ACUISection(
            title: 'Loading Animations 🎮',
            description: '6 estilos de animación inspirados en Animal Crossing',
            content: Column(
              children: [
                // Row 1: Spinner, Dots, Typing
                ACUICard(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const ACUILoadingSpinner(
                            style: ACUILoadingStyle.spinner,
                            size: 40,
                          ),
                          const SizedBox(height: ACUISpacing.sm),
                          Text(
                            'Spinner',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          const ACUILoadingSpinner(
                            style: ACUILoadingStyle.dots,
                            size: 40,
                          ),
                          const SizedBox(height: ACUISpacing.sm),
                          Text(
                            'Dots',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          const ACUILoadingSpinner(
                            style: ACUILoadingStyle.leaf,
                            size: 50,
                          ),
                          const SizedBox(height: ACUISpacing.sm),
                          Text(
                            'Leaf',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                // Row 2: Bells
                ACUICard(
                  child: Column(
                    children: [
                      const ACUILoadingSpinner(
                        style: ACUILoadingStyle.bells,
                        size: 50,
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      Text(
                        'Bouncing Bells',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.textColor.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                // Row 3: Typing
                ACUICard(
                  child: Column(
                    children: [
                      ACUILoadingSpinner(
                        style: ACUILoadingStyle.typing,
                        text: 'Cargando tu isla...',
                        color: theme.primaryColor,
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      Text(
                        'Typing Animation',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.textColor.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                // Row 4: Falling Letters
                ACUICard(
                  child: Column(
                    children: [
                      const ACUILoadingSpinner(
                        style: ACUILoadingStyle.fallingLetters,
                        text: 'LOADING',
                        size: 40,
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      Text(
                        'Falling Letters',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.textColor.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Banners
          ACUISection(
            title: 'Banners',
            description: 'Banners informativos con diferentes tipos',
            content: Column(
              children: [
                const ACUIBanner(
                  type: ACUIBannerType.info,
                  title: 'Información',
                  message:
                      'Este es un banner informativo con estilo Animal Crossing.',
                ),
                const SizedBox(height: ACUISpacing.sm),
                const ACUIBanner(
                  type: ACUIBannerType.success,
                  message: '¡Éxito! Tu isla ha sido guardada correctamente.',
                ),
                const SizedBox(height: ACUISpacing.sm),
                const ACUIBanner(
                  type: ACUIBannerType.warning,
                  title: 'Advertencia',
                  message: 'Recuerda guardar tu progreso antes de cerrar.',
                ),
                const SizedBox(height: ACUISpacing.sm),
                ACUIBanner(
                  type: ACUIBannerType.error,
                  message: 'Error al conectar con el servidor.',
                  onDismiss: () {
                    showACUISnackbar(
                      context: context,
                      message: 'Banner cerrado',
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Empty State
          ACUISection(
            title: 'Empty State',
            description: 'Estado vacío con mensaje amigable',
            content: ACUICard(
              child: SizedBox(
                height: 300,
                child: ACUIEmptyState(
                  title: 'No hay villagers',
                  message: 'Aún no has invitado a ningún villager a tu isla.',
                  icon: Text('🏝️', style: TextStyle(fontSize: 48)),
                  actionLabel: 'Invitar Villagers',
                  action: () {
                    showACUISnackbar(
                      context: context,
                      message: 'Abriendo búsqueda de villagers...',
                    );
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Container
          ACUISection(
            title: 'Container',
            description: 'Container flexible personalizable',
            content: Row(
              children: [
                Expanded(
                  child: ACUIContainer(
                    padding: const EdgeInsets.all(ACUISpacing.md),
                    color: theme.primaryColor.withValues(alpha: 0.1),
                    child: Center(
                      child: Text(
                        'Container 1',
                        style: TextStyle(
                          color: theme.textColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: ACUISpacing.sm),
                Expanded(
                  child: ACUIContainer(
                    padding: const EdgeInsets.all(ACUISpacing.md),
                    color: theme.secondaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    child: Center(
                      child: Text(
                        'Container 2',
                        style: TextStyle(
                          color: theme.textColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Expansion Panel
          ACUISection(
            title: 'Expansion Panel',
            description: 'Panel expandible con animaciones',
            content: Column(
              children: [
                ACUIExpansionPanel(
                  title: 'Información de la isla',
                  subtitle: 'Toca para expandir',
                  initiallyExpanded: _isExpanded,
                  onExpansionChanged: (expanded) {
                    setState(() => _isExpanded = expanded);
                  },
                  content: Padding(
                    padding: const EdgeInsets.only(top: ACUISpacing.sm),
                    child: Text(
                      'Tu isla es un paraíso tropical donde puedes construir, decorar y vivir tu vida de ensueño. '
                      'Invita villagers, planta árboles, y crea el hogar perfecto.',
                      style: TextStyle(
                        fontSize: 14,
                        color: theme.textColor.withValues(alpha: 0.8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: ACUISpacing.sm),
                ACUIExpansionPanel(
                  title: 'Recursos disponibles',
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: ACUISpacing.sm),
                      _buildResourceRow(theme, '🪵', 'Madera', '250'),
                      const SizedBox(height: ACUISpacing.xs),
                      _buildResourceRow(theme, '🪨', 'Piedra', '180'),
                      const SizedBox(height: ACUISpacing.xs),
                      _buildResourceRow(theme, '🌸', 'Flores', '45'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Toast Notifications 🍞
          ACUISection(
            title: 'Toast Notifications 🍞',
            description:
                'Notificaciones flotantes superpuestas - ¡muy útil para apps!',
            content: Column(
              children: [
                ACUICard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Tipos de Toast:',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      // Success Toast
                      ACUIButton(
                        onPressed: () {
                          ACUIToastController.instance.showSuccess(
                            '¡Isla guardada correctamente!',
                            title: 'Éxito',
                            icon: '✓',
                          );
                        },
                        variant: ACUIButtonVariant.primary,
                        child: const Text('Mostrar Success Toast'),
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      // Error Toast
                      ACUIButton(
                        onPressed: () {
                          ACUIToastController.instance.showError(
                            'No se pudo conectar al servidor',
                            title: 'Error',
                          );
                        },
                        variant: ACUIButtonVariant.primary,
                        child: const Text('Mostrar Error Toast'),
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      // Warning Toast
                      ACUIButton(
                        onPressed: () {
                          ACUIToastController.instance.showWarning(
                            'Recuerda guardar antes de salir',
                            title: 'Advertencia',
                          );
                        },
                        variant: ACUIButtonVariant.primary,
                        child: const Text('Mostrar Warning Toast'),
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      // Info Toast
                      ACUIButton(
                        onPressed: () {
                          ACUIToastController.instance.showInfo(
                            'Nuevo villager disponible en la isla',
                            icon: '🏝️',
                          );
                        },
                        variant: ACUIButtonVariant.primary,
                        child: const Text('Mostrar Info Toast'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                ACUICard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Posiciones:',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      // Top Position
                      ACUIButton(
                        onPressed: () {
                          ACUIToastController.instance.showSuccess(
                            'Toast en la parte superior',
                            position: ACUIToastPosition.top,
                          );
                        },
                        variant: ACUIButtonVariant.secondary,
                        child: const Text('Toast Arriba'),
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      // Center Position
                      ACUIButton(
                        onPressed: () {
                          ACUIToastController.instance.showInfo(
                            'Toast en el centro',
                            position: ACUIToastPosition.center,
                          );
                        },
                        variant: ACUIButtonVariant.secondary,
                        child: const Text('Toast Centro'),
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      // Bottom Position (default)
                      ACUIButton(
                        onPressed: () {
                          ACUIToastController.instance.showSuccess(
                            'Toast en la parte inferior (default)',
                            position: ACUIToastPosition.bottom,
                          );
                        },
                        variant: ACUIButtonVariant.secondary,
                        child: const Text('Toast Abajo'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                ACUICard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Duración personalizada:',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      ACUIButton(
                        onPressed: () {
                          ACUIToastController.instance.showSuccess(
                            'Este toast dura 5 segundos',
                            duration: const Duration(seconds: 5),
                          );
                        },
                        variant: ACUIButtonVariant.text,
                        child: const Text('Toast 5 segundos'),
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      ACUIButton(
                        onPressed: () {
                          ACUIToastController.instance.showInfo(
                            'Este toast dura solo 1 segundo',
                            duration: const Duration(seconds: 1),
                          );
                        },
                        variant: ACUIButtonVariant.text,
                        child: const Text('Toast 1 segundo'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                // Multiple toasts example
                ACUICard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Múltiples toasts simultáneos:',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.sm),
                      Text(
                        'Los toasts se pueden mostrar uno tras otro',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.textColor.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      ACUIButton(
                        onPressed: () {
                          ACUIToastController.instance.showSuccess(
                            'Primer mensaje',
                            duration: const Duration(seconds: 2),
                          );
                          Future.delayed(const Duration(milliseconds: 500), () {
                            ACUIToastController.instance.showInfo(
                              'Segundo mensaje',
                              duration: const Duration(seconds: 2),
                            );
                          });
                          Future.delayed(const Duration(seconds: 1), () {
                            ACUIToastController.instance.showWarning(
                              'Tercer mensaje',
                              duration: const Duration(seconds: 2),
                            );
                          });
                        },
                        child: const Text('Mostrar 3 Toasts'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),
        ],
      ),
    );
  }

  Widget _buildResourceRow(
    dynamic theme,
    String icon,
    String name,
    String count,
  ) {
    return Row(
      children: [
        Text(icon, style: const TextStyle(fontSize: 20)),
        const SizedBox(width: ACUISpacing.sm),
        Expanded(
          child: Text(
            name,
            style: TextStyle(fontSize: 14, color: theme.textColor),
          ),
        ),
        Text(
          count,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: theme.primaryColor,
          ),
        ),
      ],
    );
  }
}
