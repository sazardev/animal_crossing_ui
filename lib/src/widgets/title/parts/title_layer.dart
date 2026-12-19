part of '../acui_title.dart';

class _TitleLayer extends StatelessWidget {
  const _TitleLayer({required this.title, required this.style});

  final String title;
  final _TitleStyle style;

  @override
  Widget build(BuildContext context) {
    final f = style.fontSize;
    return Padding(
      padding: EdgeInsets.only(bottom: f * 0.45, right: f * 0.1),
      child: SizedBox(
        height: f * 2.1,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned(
              left: 0,
              top: 0,
              right: f * 0.5,
              bottom: f * 0.34,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: style.back,
                  borderRadius: BorderRadius.circular(f * 0.32),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: f * 0.26, top: f * 0.3),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: style.front,
                  borderRadius: BorderRadius.circular(f * 0.32),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x14000000),
                      blurRadius: f * 0.16,
                      offset: Offset(0, f * 0.1),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: f * 1.4,
                    vertical: f * 0.4,
                  ),
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: style.labelStyle(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
