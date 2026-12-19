import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';

/// Scaffolds Page - Pre-built screen layouts!
class ScaffoldsPage extends StatefulWidget {
  const ScaffoldsPage({super.key});

  @override
  State<ScaffoldsPage> createState() => _ScaffoldsPageState();
}

class _ScaffoldsPageState extends State<ScaffoldsPage> {
  int _selectedScaffoldIndex = 0;

  final List<_ScaffoldExample> _scaffoldExamples = const [
    _ScaffoldExample(
      title: 'Simple',
      description: 'Layout simple con contenido y app bar',
      type: ACUIScaffoldType.simple,
    ),
    _ScaffoldExample(
      title: 'With Drawer',
      description: 'Layout con navegación lateral',
      type: ACUIScaffoldType.withDrawer,
    ),
    _ScaffoldExample(
      title: 'Dashboard',
      description: 'Grid de tarjetas estilo dashboard',
      type: ACUIScaffoldType.dashboard,
    ),
    _ScaffoldExample(
      title: 'Form',
      description: 'Layout centrado para formularios',
      type: ACUIScaffoldType.form,
    ),
    _ScaffoldExample(
      title: 'List',
      description: 'Lista completa scrolleable',
      type: ACUIScaffoldType.list,
    ),
    _ScaffoldExample(
      title: 'Split',
      description: 'Dos columnas: sidebar + contenido',
      type: ACUIScaffoldType.split,
    ),
    _ScaffoldExample(
      title: 'Gallery',
      description: 'Grid gallery para imágenes',
      type: ACUIScaffoldType.gallery,
    ),
    _ScaffoldExample(
      title: 'Chat',
      description: 'Interfaz estilo chat',
      type: ACUIScaffoldType.chat,
    ),
    _ScaffoldExample(
      title: 'Feed',
      description: 'Feed estilo redes sociales',
      type: ACUIScaffoldType.feed,
    ),
    _ScaffoldExample(
      title: 'Settings',
      description: 'Página de configuración',
      type: ACUIScaffoldType.settings,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return DemoScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DemoPageHeader(
            title: 'Scaffolds Predefinidos',
            subtitle: 'Layouts de pantalla completos y listos para usar.',
          ),
          const SizedBox(height: ACUISpacing.xs),
          ACUISection(
            title: 'Tipos de Pantallas',
            description:
                '¡Elige el tipo de pantalla que necesitas y personalízala!',
            content: Column(
              children: [
                // Selector de scaffold
                Wrap(
                  spacing: ACUISpacing.sm,
                  runSpacing: ACUISpacing.sm,
                  children: List.generate(_scaffoldExamples.length, (index) {
                    final example = _scaffoldExamples[index];
                    final isSelected = _selectedScaffoldIndex == index;

                    return ACUICard(
                      hoverable: true,
                      onTap: () =>
                          setState(() => _selectedScaffoldIndex = index),
                      color: isSelected
                          ? theme.primaryColor.withValues(alpha: 0.2)
                          : theme.surfaceColor,
                      borderColor: isSelected ? theme.primaryColor : null,
                      padding: const EdgeInsets.all(ACUISpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            example.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            example.description,
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),

                const SizedBox(height: ACUISpacing.lg),

                // Botón para ver ejemplo
                ACUIButton(
                  onPressed: () {
                    _showScaffoldExample(
                      context,
                      _scaffoldExamples[_selectedScaffoldIndex].type,
                      _scaffoldExamples[_selectedScaffoldIndex].title,
                    );
                  },
                  variant: ACUIButtonVariant.primary,
                  child: const Text('¡Ver Ejemplo Completo!'),
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Documentation section
          ACUISection(
            title: 'Cómo Usar',
            description: 'Código de ejemplo para el scaffold seleccionado',
            content: ACUICard(
              color: theme.surfaceColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _getCodeExample(
                      _scaffoldExamples[_selectedScaffoldIndex].type,
                    ),
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'monospace',
                      color: theme.textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Features section
          ACUISection(
            title: 'Características',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFeature(
                  'Responsive - Se adapta a móvil, tablet y desktop',
                ),
                _buildFeature('Personalizable - Colores, padding, etc.'),
                _buildFeature('Fácil de usar - Solo elige el tipo y listo'),
                _buildFeature('Modular - Combina con otros componentes ACUI'),
                _buildFeature('Optimizado - Rendimiento perfecto'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeature(String text) {
    final theme = ACUITheme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: ACUISpacing.sm),
      child: Text(text, style: TextStyle(fontSize: 14, color: theme.textColor)),
    );
  }

  String _getCodeExample(ACUIScaffoldType type) {
    switch (type) {
      case ACUIScaffoldType.simple:
        return '''
ACUIScaffold(
  type: ACUIScaffoldType.simple,
  title: '¡Mi Pantalla!',
  child: Column(
    children: [
      ACUICard(child: Text('Contenido aquí')),
      ACUIButton(
        onPressed: () {},
        child: Text('¡Acción!'),
      ),
    ],
  ),
)''';

      case ACUIScaffoldType.withDrawer:
        return '''
ACUIScaffold(
  type: ACUIScaffoldType.withDrawer,
  title: 'Con Drawer',
  drawer: ACUIDrawer(
    sections: [
      ACUIDrawerSection(
        title: 'Menú',
        items: [
          ACUIDrawerItem(title: 'Inicio'),
          ACUIDrawerItem(title: 'Perfil'),
        ],
      ),
    ],
  ),
  children: [
    ACUICard(child: Text('Contenido')),
  ],
)''';

      case ACUIScaffoldType.dashboard:
        return '''
ACUIScaffold(
  type: ACUIScaffoldType.dashboard,
  title: 'Dashboard',
  dashboardColumns: 3, // Auto en mobile/tablet
  children: [
    ACUICard(child: Text('Widget 1')),
    ACUICard(child: Text('Widget 2')),
    ACUICard(child: Text('Widget 3')),
    ACUICard(child: Text('Widget 4')),
  ],
)''';

      case ACUIScaffoldType.form:
        return '''
ACUIScaffold(
  type: ACUIScaffoldType.form,
  title: 'Formulario',
  formMaxWidth: 500,
  children: [
    ACUITextField(hintText: 'Nombre'),
    SizedBox(height: 16),
    ACUITextField(hintText: 'Email'),
    SizedBox(height: 16),
    ACUIButton(
      onPressed: () {},
      child: Text('Enviar'),
    ),
  ],
)''';

      case ACUIScaffoldType.list:
        return '''
ACUIScaffold(
  type: ACUIScaffoldType.list,
  title: 'Mi Lista',
  children: [
    ACUIListTile(title: 'Item 1'),
    ACUIListTile(title: 'Item 2'),
    ACUIListTile(title: 'Item 3'),
  ],
)''';

      case ACUIScaffoldType.split:
        return '''
ACUIScaffold(
  type: ACUIScaffoldType.split,
  title: 'Split Layout',
  sidebarWidth: 300,
  sidebarContent: Column(
    children: [
      ACUICard(child: Text('Sidebar')),
    ],
  ),
  children: [
    ACUICard(child: Text('Contenido principal')),
  ],
)''';

      case ACUIScaffoldType.gallery:
        return '''
ACUIScaffold(
  type: ACUIScaffoldType.gallery,
  title: 'Galería',
  galleryColumns: 4, // Auto en mobile/tablet
  galleryAspectRatio: 1.0,
  children: [
    ACUICard(child: Text('Elemento')),
    ACUICard(child: Text('Elemento')),
    ACUICard(child: Text('Elemento')),
  ],
)''';

      case ACUIScaffoldType.chat:
        return '''
ACUIScaffold(
  type: ACUIScaffoldType.chat,
  title: 'Chat',
  chatInputBuilder: () => Container(
    padding: EdgeInsets.all(16),
    child: ACUITextField(hintText: 'Mensaje...'),
  ),
  children: [
    ChatMessage(text: 'Hola!', isMe: true),
    ChatMessage(text: 'Hola! ¿Cómo estás?', isMe: false),
  ],
)''';

      case ACUIScaffoldType.feed:
        return '''
ACUIScaffold(
  type: ACUIScaffoldType.feed,
  title: 'Feed',
  feedLoadMoreCallback: () async {
    // Cargar más posts
  },
  children: [
    ACUICard(child: Text('Post 1')),
    ACUICard(child: Text('Post 2')),
    ACUICard(child: Text('Post 3')),
  ],
)''';

      case ACUIScaffoldType.settings:
        return '''
ACUIScaffold(
  type: ACUIScaffoldType.settings,
  title: 'Configuración',
  children: [
    ACUISection(
      title: 'General',
      content: Column(
        children: [
          ACUIListTile(title: 'Notificaciones'),
          ACUIListTile(title: 'Sonido'),
        ],
      ),
    ),
  ],
)''';
    }
  }

  void _showScaffoldExample(
    BuildContext context,
    ACUIScaffoldType type,
    String title,
  ) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) {
          return _ScaffoldExamplePage(type: type, title: title);
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
      ),
    );
  }
}

// Página de ejemplo para cada scaffold
class _ScaffoldExamplePage extends StatefulWidget {
  const _ScaffoldExamplePage({required this.type, required this.title});

  final ACUIScaffoldType type;
  final String title;

  @override
  State<_ScaffoldExamplePage> createState() => _ScaffoldExamplePageState();
}

class _ScaffoldExamplePageState extends State<_ScaffoldExamplePage> {
  String? _selectedDrawerItem;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    // Build appropriate example based on type
    switch (widget.type) {
      case ACUIScaffoldType.simple:
        return ACUIScaffold(
          type: ACUIScaffoldType.simple,
          title: widget.title,
          leading: _buildBackButton(context),
          children: _buildSimpleContent(theme),
        );

      case ACUIScaffoldType.withDrawer:
        return ACUIScaffold(
          type: ACUIScaffoldType.withDrawer,
          title: widget.title,
          drawer: _buildExampleDrawer(theme),
          onDrawerChanged: (isOpen) {
            debugPrint('Drawer is ${isOpen ? 'open' : 'closed'}');
          },
          children: _buildDashboardContent(theme),
        );

      case ACUIScaffoldType.dashboard:
        return ACUIScaffold(
          type: ACUIScaffoldType.dashboard,
          title: widget.title,
          leading: _buildBackButton(context),
          dashboardColumns: 3,
          children: _buildDashboardContent(theme),
        );

      case ACUIScaffoldType.form:
        return ACUIScaffold(
          type: ACUIScaffoldType.form,
          title: widget.title,
          leading: _buildBackButton(context),
          formMaxWidth: 500,
          children: _buildFormContent(theme),
        );

      case ACUIScaffoldType.list:
        return ACUIScaffold(
          type: ACUIScaffoldType.list,
          title: widget.title,
          leading: _buildBackButton(context),
          children: _buildListContent(theme),
        );

      case ACUIScaffoldType.split:
        return ACUIScaffold(
          type: ACUIScaffoldType.split,
          title: widget.title,
          leading: _buildBackButton(context),
          sidebarWidth: 280,
          sidebarContent: _buildSidebarContent(theme),
          children: _buildSimpleContent(theme),
        );

      case ACUIScaffoldType.gallery:
        return ACUIScaffold(
          type: ACUIScaffoldType.gallery,
          title: widget.title,
          leading: _buildBackButton(context),
          galleryColumns: 4,
          galleryAspectRatio: 1.0,
          children: _buildGalleryContent(theme),
        );

      case ACUIScaffoldType.chat:
        return ACUIScaffold(
          type: ACUIScaffoldType.chat,
          title: widget.title,
          leading: _buildBackButton(context),
          chatInputBuilder: () => _buildChatInput(theme),
          children: _buildChatContent(theme),
        );

      case ACUIScaffoldType.feed:
        return ACUIScaffold(
          type: ACUIScaffoldType.feed,
          title: widget.title,
          leading: _buildBackButton(context),
          feedLoadMoreCallback: () async {
            await Future<void>.delayed(const Duration(seconds: 1));
            debugPrint('Loading more...');
          },
          children: _buildFeedContent(theme),
        );

      case ACUIScaffoldType.settings:
        return ACUIScaffold(
          type: ACUIScaffoldType.settings,
          title: widget.title,
          leading: _buildBackButton(context),
          children: _buildSettingsContent(theme),
        );
    }
  }

  Widget _buildBackButton(BuildContext context) {
    // ACUIAppBar applies DefaultTextStyle with contrast color automatically
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        padding: const EdgeInsets.all(ACUISpacing.sm),
        child: const Text(
          'Volver',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  List<Widget> _buildSimpleContent(ACUIThemeData theme) {
    return [
      ACUICard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '¡Bienvenido!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: theme.textColor,
              ),
            ),
            const SizedBox(height: ACUISpacing.sm),
            Text(
              'Este es un ejemplo de layout simple. Perfecto para pantallas básicas.',
              style: TextStyle(color: theme.textColor),
            ),
          ],
        ),
      ),
      const SizedBox(height: ACUISpacing.md),
      ACUIButton(onPressed: () {}, child: const Text('¡Acción Principal!')),
      const SizedBox(height: ACUISpacing.sm),
      ACUIButton(
        onPressed: () {},
        variant: ACUIButtonVariant.secondary,
        child: const Text('Acción Secundaria'),
      ),
    ];
  }

  List<Widget> _buildDashboardContent(ACUIThemeData theme) {
    return List.generate(8, (index) {
      return ACUICard(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Widget ${index + 1}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: theme.textColor,
              ),
            ),
          ],
        ),
      );
    });
  }

  List<Widget> _buildFormContent(ACUIThemeData theme) {
    return [
      Text(
        'Formulario de Ejemplo',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: theme.textColor,
        ),
      ),
      const SizedBox(height: ACUISpacing.lg),
      ACUITextField(
        controller: TextEditingController(),
        placeholder: 'Nombre completo',
      ),
      const SizedBox(height: ACUISpacing.md),
      ACUITextField(controller: TextEditingController(), placeholder: 'Email'),
      const SizedBox(height: ACUISpacing.md),
      ACUITextField(
        controller: TextEditingController(),
        placeholder: 'Mensaje',
        maxLines: 4,
      ),
      const SizedBox(height: ACUISpacing.lg),
      ACUIButton(
        onPressed: () {},
        variant: ACUIButtonVariant.primary,
        child: const Text('Enviar'),
      ),
    ];
  }

  List<Widget> _buildListContent(ACUIThemeData theme) {
    return List.generate(20, (index) {
      return ACUICard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Item ${index + 1}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: theme.textColor,
              ),
            ),
            const SizedBox(height: ACUISpacing.xxs),
            Text(
              'Descripción del item',
              style: TextStyle(
                fontSize: 12,
                color: theme.textColor.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildSidebarContent(ACUIThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(ACUISpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sidebar',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.lg),
          ...['Inicio', 'Perfil', 'Mensajes', 'Configuración'].map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: ACUISpacing.sm),
              child: ACUICard(
                color: theme.surfaceColor,
                child: Text(item, style: TextStyle(color: theme.textColor)),
              ),
            );
          }),
        ],
      ),
    );
  }

  List<Widget> _buildGalleryContent(ACUIThemeData theme) {
    return List.generate(24, (index) {
      return ACUICard(
        color: theme.primaryColor.withValues(alpha: 0.1),
        child: Center(
          child: Text(
            'Elemento ${index + 1}',
            style: TextStyle(fontSize: 14, color: theme.textColor),
          ),
        ),
      );
    });
  }

  Widget _buildChatInput(ACUIThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(ACUISpacing.md),
      color: theme.surfaceColor,
      child: Row(
        children: [
          Expanded(
            child: ACUITextField(
              controller: TextEditingController(),
              placeholder: 'Escribe un mensaje...',
            ),
          ),
          const SizedBox(width: ACUISpacing.sm),
          ACUIButton(
            onPressed: () {},
            variant: ACUIButtonVariant.primary,
            child: const Text('Enviar'),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildChatContent(ACUIThemeData theme) {
    final messages = [
      {'text': '¡Hola! ¿Cómo estás?', 'isMe': false},
      {'text': '¡Muy bien! ¿Y tú?', 'isMe': true},
      {'text': 'Perfecto, gracias', 'isMe': false},
      {'text': '¿Vienes a mi isla hoy?', 'isMe': false},
      {'text': '¡Claro! A las 5pm', 'isMe': true},
    ];

    return messages.map((msg) {
      final isMe = msg['isMe']! as bool;
      return Align(
        alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.only(bottom: ACUISpacing.sm),
          constraints: const BoxConstraints(maxWidth: 300),
          child: ACUICard(
            color: isMe
                ? theme.primaryColor.withValues(alpha: 0.2)
                : theme.surfaceColor,
            child: Text(
              msg['text']! as String,
              style: TextStyle(color: theme.textColor),
            ),
          ),
        ),
      );
    }).toList();
  }

  List<Widget> _buildFeedContent(ACUIThemeData theme) {
    return List.generate(10, (index) {
      return ACUICard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Usuario ${index + 1}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: theme.textColor,
              ),
            ),
            Text(
              'Hace ${index + 1}h',
              style: TextStyle(
                fontSize: 12,
                color: theme.textColor.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: ACUISpacing.md),
            Text(
              '¡Miren mi nueva isla!',
              style: TextStyle(color: theme.textColor),
            ),
          ],
        ),
      );
    });
  }

  List<Widget> _buildSettingsContent(ACUIThemeData theme) {
    return [
      ACUISection(
        title: 'General',
        content: Column(
          children: [
            _buildSettingsItem(theme, 'Notificaciones'),
            _buildSettingsItem(theme, 'Sonido'),
            _buildSettingsItem(theme, 'Idioma'),
          ],
        ),
      ),
      ACUISection(
        title: 'Cuenta',
        content: Column(
          children: [
            _buildSettingsItem(theme, 'Perfil'),
            _buildSettingsItem(theme, 'Privacidad'),
            _buildSettingsItem(theme, 'Suscripción'),
          ],
        ),
      ),
    ];
  }

  Widget _buildSettingsItem(ACUIThemeData theme, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: ACUISpacing.sm),
      child: ACUICard(
        color: theme.surfaceColor,
        child: Text(title, style: TextStyle(color: theme.textColor)),
      ),
    );
  }

  ACUIDrawer _buildExampleDrawer(ACUIThemeData theme) {
    return ACUIDrawer(
      width: 280,
      header: ACUIDrawerHeader(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: theme.primaryColor,
                borderRadius: BorderRadius.circular(ACUIBorderRadius.full),
              ),
              alignment: Alignment.center,
              child: Text(
                'MI',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: theme.surfaceColor,
                ),
              ),
            ),
            const SizedBox(height: ACUISpacing.sm),
            Text(
              'Mi Isla',
              style: ACUITextStyles.headlineSmall.copyWith(
                color: theme.textColor,
              ),
            ),
          ],
        ),
      ),
      sections: [
        ACUIDrawerSection(
          title: 'NAVEGACIÓN',
          items: [
            ACUIDrawerItem(
              title: 'Inicio',
              isSelected: _selectedDrawerItem == 'home',
              onTap: () => setState(() => _selectedDrawerItem = 'home'),
            ),
            ACUIDrawerItem(
              title: 'Perfil',
              isSelected: _selectedDrawerItem == 'profile',
              onTap: () => setState(() => _selectedDrawerItem = 'profile'),
            ),
            ACUIDrawerItem(
              title: 'Configuración',
              isSelected: _selectedDrawerItem == 'settings',
              onTap: () => setState(() => _selectedDrawerItem = 'settings'),
            ),
          ],
        ),
      ],
    );
  }
}

class _ScaffoldExample {
  const _ScaffoldExample({
    required this.title,
    required this.description,
    required this.type,
  });

  final String title;
  final String description;
  final ACUIScaffoldType type;
}
