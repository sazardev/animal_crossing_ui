import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';

/// Navigation & Transitions Page - Show off drawer and page transitions!
class NavigationTransitionsPage extends StatefulWidget {
  const NavigationTransitionsPage({super.key});

  @override
  State<NavigationTransitionsPage> createState() =>
      _NavigationTransitionsPageState();
}

class _NavigationTransitionsPageState extends State<NavigationTransitionsPage> {
  String _selectedDrawerItem = 'home';

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return DemoScroll(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Navegación y Transiciones',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: theme.primaryColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.sm),
          Text(
            '¡Drawer personalizado y transiciones divertidas entre pantallas!',
            style: TextStyle(
              fontSize: 16,
              color: theme.textColor.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: ACUISpacing.xl),

          // Drawer Demo
          ACUISection(
            title: 'Drawer Personalizado',
            description: 'Menú lateral organizado con secciones y diseño plano',
            content: ACUICard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Características:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: theme.textColor,
                    ),
                  ),
                  const SizedBox(height: ACUISpacing.sm),
                  _buildFeature('Header personalizable'),
                  _buildFeature('Secciones organizadas'),
                  _buildFeature('Items con íconos y subtítulos'),
                  _buildFeature('Estado seleccionado'),
                  _buildFeature('Footer opcional'),
                  _buildFeature('Animación suave de apertura'),
                  const SizedBox(height: ACUISpacing.md),
                  ACUIButton(
                    onPressed: () {
                      showACUIDrawer(
                        context: context,
                        drawer: _buildExampleDrawer(),
                      );
                    },
                    child: const Text('Abrir Drawer de Ejemplo'),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Page Transitions Demo
          ACUISection(
            title: 'Transiciones de Pantalla',
            description: 'Animaciones divertidas para navegar entre pantallas',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ResponsiveGrid(
                  minItemWidth: 280,
                  maxColumns: 3,
                  children: [
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '1. Slide (Deslizar)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            'Desliza desde la derecha - la transición clásica',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Slide Transition',
                                  color: Color(0xFFFFB7C5),
                                ),
                                type: ACUIPageTransitionType.slide,
                              );
                            },
                            variant: ACUIButtonVariant.secondary,
                            child: const Text('Probar Slide'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '2. Fade (Desvanecer)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            'Aparece suavemente con fade in/out',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Fade Transition',
                                  color: Color(0xFF87CEEB),
                                ),
                                type: ACUIPageTransitionType.fade,
                              );
                            },
                            variant: ACUIButtonVariant.secondary,
                            child: const Text('Probar Fade'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '3. Scale (Escalar)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            'Crece desde el centro con efecto zoom',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Scale Transition',
                                  color: Color(0xFF9ACD7B),
                                ),
                                type: ACUIPageTransitionType.scale,
                              );
                            },
                            variant: ACUIButtonVariant.secondary,
                            child: const Text('Probar Scale'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '4. Rotation (Rotar)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            'Gira ligeramente mientras aparece - ¡divertido!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Rotation Transition',
                                  color: Color(0xFFE6B8E6),
                                ),
                                type: ACUIPageTransitionType.rotation,
                              );
                            },
                            variant: ACUIButtonVariant.secondary,
                            child: const Text('Probar Rotation'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '5. Slide Up (Modal)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            'Sube desde abajo como un modal',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Slide Up Transition',
                                  color: Color(0xFFFFB347),
                                ),
                                type: ACUIPageTransitionType.slideUp,
                              );
                            },
                            variant: ACUIButtonVariant.secondary,
                            child: const Text('Probar Slide Up'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '6. Zoom (Explosión)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            'Zoom dramático desde muy pequeño - ¡impactante!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Zoom Transition',
                                  color: Color(0xFFFF6B6B),
                                ),
                                type: ACUIPageTransitionType.zoom,
                              );
                            },
                            variant: ACUIButtonVariant.secondary,
                            child: const Text('Probar Zoom'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '7. Slide + Fade (Combo)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            'Combina deslizado con desvanecimiento - elegante',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Slide Fade Transition',
                                  color: Color(0xFF4ECDC4),
                                ),
                                type: ACUIPageTransitionType.slideFade,
                              );
                            },
                            variant: ACUIButtonVariant.secondary,
                            child: const Text('Probar Slide+Fade'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '8. Circular Reveal (Descubrimiento)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            'Se revela en círculo - ¡como descubrir nueva área!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithCircularReveal<void>(
                                const _DemoPage(
                                  title: 'Circular Reveal',
                                  color: Color(0xFFFFA07A),
                                ),
                                duration: const Duration(milliseconds: 600),
                              );
                            },
                            variant: ACUIButtonVariant.secondary,
                            child: const Text('Probar Circular Reveal'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ACUISpacing.xl),
                Text(
                  '¡Transiciones EXTRA Juguetonas!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.sm),
                Text(
                  '¡Las más divertidas y creativas al estilo Animal Crossing!',
                  style: TextStyle(
                    fontSize: 14,
                    color: theme.textColor.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: ACUISpacing.lg),
                const SizedBox(height: ACUISpacing.lg),
                ResponsiveGrid(
                  minItemWidth: 280,
                  maxColumns: 3,
                  children: [
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '9. Bounce (Rebote)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            '¡Rebote súper juguetón como saltar en la isla!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Bounce!',
                                  color: Color(0xFFFFD93D),
                                ),
                                type: ACUIPageTransitionType.bounce,
                                duration: const Duration(milliseconds: 800),
                              );
                            },
                            variant: ACUIButtonVariant.primary,
                            child: const Text('¡Probar Rebote!'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '10. Star Spin (Estrella)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            '¡Gira como una estrella mágica de Animal Crossing!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Star Spin!',
                                  color: Color(0xFFFFB6C1),
                                ),
                                type: ACUIPageTransitionType.starSpin,
                                duration: const Duration(milliseconds: 600),
                              );
                            },
                            variant: ACUIButtonVariant.primary,
                            child: const Text('¡Girar Estrella!'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '11. Floating Balloon (Globo)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            '¡Flota desde abajo rebotando como un globo!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Floating Balloon!',
                                  color: Color(0xFF98D8C8),
                                ),
                                type: ACUIPageTransitionType.floatingBalloon,
                                duration: const Duration(milliseconds: 1000),
                              );
                            },
                            variant: ACUIButtonVariant.primary,
                            child: const Text('¡Flotar Globo!'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '12. Falling Leaf (Hoja)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            '¡Cae y gira como una hoja en otoño!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Falling Leaf!',
                                  color: Color(0xFFB5A642),
                                ),
                                type: ACUIPageTransitionType.fallingLeaf,
                                duration: const Duration(milliseconds: 700),
                              );
                            },
                            variant: ACUIButtonVariant.primary,
                            child: const Text('¡Hoja Cayendo!'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '13. Surprise Box (Caja)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            '¡Se abre como una caja sorpresa en 3D!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Surprise Box!',
                                  color: Color(0xFFE07A5F),
                                ),
                                type: ACUIPageTransitionType.surpriseBox,
                                duration: const Duration(milliseconds: 600),
                              );
                            },
                            variant: ACUIButtonVariant.primary,
                            child: const Text('¡Abrir Caja!'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '14. Ocean Wave (Ola)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            '¡Ondula como las olas del mar en la playa!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Ocean Wave!',
                                  color: Color(0xFF5DADE2),
                                ),
                                type: ACUIPageTransitionType.oceanWave,
                                duration: const Duration(milliseconds: 800),
                              );
                            },
                            variant: ACUIButtonVariant.primary,
                            child: const Text('¡Ola del Mar!'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '15. Elastic Zoom (Elástico)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            '¡Zoom súper elástico con rebote giratorio!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Elastic Zoom!',
                                  color: Color(0xFFAB47BC),
                                ),
                                type: ACUIPageTransitionType.elasticZoom,
                                duration: const Duration(milliseconds: 900),
                              );
                            },
                            variant: ACUIButtonVariant.primary,
                            child: const Text('¡Zoom Elástico!'),
                          ),
                        ],
                      ),
                    ),
                    ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            '16. Carousel (Carrusel)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.xs),
                          Text(
                            '¡Gira en 3D como un carrusel mágico!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: ACUISpacing.md),
                          ACUIButton(
                            onPressed: () {
                              context.pushWithTransition<void>(
                                const _DemoPage(
                                  title: 'Carousel!',
                                  color: Color(0xFFEC407A),
                                ),
                                type: ACUIPageTransitionType.carousel,
                                duration: const Duration(milliseconds: 500),
                              );
                            },
                            variant: ACUIButtonVariant.primary,
                            child: const Text('¡Girar Carrusel!'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // ¡SECCIÓN DE BOUNCE EXTREMO! - Más transiciones estilo bounce
          ACUISection(
            title: '¡MÁS BOUNCE! - Transiciones Extra Rebotonas',
            description:
                '¡Las transiciones más elásticas y rebotonas de todas!',
            content: ResponsiveGrid(
              minItemWidth: 280,
              maxColumns: 3,
              children: [
                ACUICard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '17. Super Bounce (Super Rebote)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      Text(
                        '¡El rebote más exagerado! Como saltar en un trampolín',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.textColor.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      ACUIButton(
                        onPressed: () {
                          context.pushWithTransition<void>(
                            const _DemoPage(
                              title: 'Super Bounce!',
                              color: Color(0xFFFF6B6B),
                            ),
                            type: ACUIPageTransitionType.superBounce,
                            duration: const Duration(milliseconds: 1000),
                          );
                        },
                        variant: ACUIButtonVariant.primary,
                        child: const Text('¡SUPER REBOTE!'),
                      ),
                    ],
                  ),
                ),
                ACUICard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '18. Bounce Ball (Pelota Rebotadora)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      Text(
                        '¡Rebota de lado a lado como una pelota!',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.textColor.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      ACUIButton(
                        onPressed: () {
                          context.pushWithTransition<void>(
                            const _DemoPage(
                              title: 'Bounce Ball!',
                              color: Color(0xFF4ECDC4),
                            ),
                            type: ACUIPageTransitionType.bounceBall,
                            duration: const Duration(milliseconds: 800),
                          );
                        },
                        variant: ACUIButtonVariant.primary,
                        child: const Text('¡Pelota Rebotona!'),
                      ),
                    ],
                  ),
                ),
                ACUICard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '19. Spring Pop (Pop de Resorte)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      Text(
                        '¡Aparece con efecto de resorte desde el centro!',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.textColor.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      ACUIButton(
                        onPressed: () {
                          context.pushWithTransition<void>(
                            const _DemoPage(
                              title: 'Spring Pop!',
                              color: Color(0xFFFF9FF3),
                            ),
                            type: ACUIPageTransitionType.springPop,
                            duration: const Duration(milliseconds: 900),
                          );
                        },
                        variant: ACUIButtonVariant.primary,
                        child: const Text('¡Pop de Resorte!'),
                      ),
                    ],
                  ),
                ),
                ACUICard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '20. Party Bounce (Fiesta de Rebotes)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      Text(
                        '¡Rebota en múltiples direcciones como confeti!',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.textColor.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      ACUIButton(
                        onPressed: () {
                          context.pushWithTransition<void>(
                            const _DemoPage(
                              title: 'Party Bounce!',
                              color: Color(0xFFFECA57),
                            ),
                            type: ACUIPageTransitionType.partyBounce,
                            duration: const Duration(milliseconds: 1000),
                          );
                        },
                        variant: ACUIButtonVariant.primary,
                        child: const Text('¡Fiesta de Rebotes!'),
                      ),
                    ],
                  ),
                ),
                ACUICard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '21. Bounce Slide (Deslizamiento Rebotón)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      Text(
                        '¡Entra deslizándose con rebote!',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.textColor.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      ACUIButton(
                        onPressed: () {
                          context.pushWithTransition<void>(
                            const _DemoPage(
                              title: 'Bounce Slide!',
                              color: Color(0xFF54A0FF),
                            ),
                            type: ACUIPageTransitionType.bounceSlide,
                            duration: const Duration(milliseconds: 850),
                          );
                        },
                        variant: ACUIButtonVariant.primary,
                        child: const Text('¡Deslizar y Rebotar!'),
                      ),
                    ],
                  ),
                ),
                ACUICard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '22. Elastic Scale (Escala Elástica)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.xs),
                      Text(
                        '¡La escala más elástica con oscilaciones!',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.textColor.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: ACUISpacing.md),
                      ACUIButton(
                        onPressed: () {
                          context.pushWithTransition<void>(
                            const _DemoPage(
                              title: 'Elastic Scale!',
                              color: Color(0xFFEE5A6F),
                            ),
                            type: ACUIPageTransitionType.elasticScale,
                            duration: const Duration(milliseconds: 950),
                          );
                        },
                        variant: ACUIButtonVariant.primary,
                        child: const Text('¡Escala Elástica!'),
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

  Widget _buildFeature(String text) {
    final theme = ACUITheme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: ACUISpacing.xs),
      child: Text(text, style: TextStyle(fontSize: 14, color: theme.textColor)),
    );
  }

  Widget _buildExampleDrawer() {
    final theme = ACUITheme.of(context);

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
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Animal Crossing UI',
              style: ACUITextStyles.bodySmall.copyWith(
                color: theme.textColor.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
      sections: [
        ACUIDrawerSection(
          title: 'PRINCIPAL',
          items: [
            ACUIDrawerItem(
              title: 'Inicio',
              subtitle: 'Página principal',
              isSelected: _selectedDrawerItem == 'home',
              onTap: () {
                setState(() => _selectedDrawerItem = 'home');
                Navigator.of(context).pop();
                ACUIToastController.instance.showInfo('Inicio seleccionado');
              },
            ),
            ACUIDrawerItem(
              title: 'Componentes',
              subtitle: 'Ver todos los widgets',
              isSelected: _selectedDrawerItem == 'components',
              onTap: () {
                setState(() => _selectedDrawerItem = 'components');
                Navigator.of(context).pop();
                ACUIToastController.instance.showInfo(
                  'Componentes seleccionado',
                );
              },
            ),
            ACUIDrawerItem(
              title: 'Temas',
              subtitle: 'Personaliza colores',
              trailing: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: ACUISpacing.xs,
                  vertical: ACUISpacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: theme.primaryColor,
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
                ),
                child: Text(
                  '16',
                  style: ACUITextStyles.labelSmall.copyWith(
                    color: const Color(0xFFFFFFFF),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              isSelected: _selectedDrawerItem == 'themes',
              onTap: () {
                setState(() => _selectedDrawerItem = 'themes');
                Navigator.of(context).pop();
                ACUIToastController.instance.showInfo('Temas seleccionado');
              },
            ),
          ],
        ),
        ACUIDrawerSection(
          title: 'HERRAMIENTAS',
          items: [
            ACUIDrawerItem(
              title: 'Utilidades',
              isSelected: _selectedDrawerItem == 'utilities',
              onTap: () {
                setState(() => _selectedDrawerItem = 'utilities');
                Navigator.of(context).pop();
                ACUIToastController.instance.showInfo(
                  'Utilidades seleccionado',
                );
              },
            ),
            ACUIDrawerItem(
              title: 'Layouts',
              isSelected: _selectedDrawerItem == 'layouts',
              onTap: () {
                setState(() => _selectedDrawerItem = 'layouts');
                Navigator.of(context).pop();
                ACUIToastController.instance.showInfo('Layouts seleccionado');
              },
            ),
          ],
        ),
        ACUIDrawerSection(
          title: 'JUEGO',
          showDivider: false,
          items: [
            ACUIDrawerItem(
              title: 'Componentes AC',
              subtitle: 'Inspirados en el juego',
              isSelected: _selectedDrawerItem == 'game',
              onTap: () {
                setState(() => _selectedDrawerItem = 'game');
                Navigator.of(context).pop();
                ACUIToastController.instance.showInfo(
                  'Componentes AC seleccionado',
                );
              },
            ),
          ],
        ),
      ],
      footer: Column(
        children: [
          Container(height: 1, color: theme.textColor.withValues(alpha: 0.1)),
          const SizedBox(height: ACUISpacing.sm),
          ACUIButton(
            onPressed: () {
              Navigator.of(context).pop();
              ACUIToastController.instance.showSuccess(
                '¡Configuración actualizada!',
              );
            },
            variant: ACUIButtonVariant.text,
            size: ACUIButtonSize.small,
            child: const Text('Configuración'),
          ),
        ],
      ),
    );
  }
}

// Demo page for transitions
class _DemoPage extends StatelessWidget {
  const _DemoPage({required this.title, required this.color});

  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: color,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: ACUISpacing.xl),
            Padding(
              padding: const EdgeInsets.all(ACUISpacing.lg),
              child: ACUICard(
                child: Column(
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: ACUISpacing.lg),
                    Text(
                      '¡Esta es una página de demostración!',
                      style: TextStyle(
                        fontSize: 16,
                        color: const Color(0xFF000000).withValues(alpha: 0.7),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: ACUISpacing.sm),
                    Text(
                      'Observa cómo entró con la transición $title',
                      style: TextStyle(
                        fontSize: 14,
                        color: const Color(0xFF000000).withValues(alpha: 0.5),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: ACUISpacing.xl),
                    ACUIButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text('Volver Atrás'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
