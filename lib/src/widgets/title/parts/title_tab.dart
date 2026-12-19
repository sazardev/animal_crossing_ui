part of '../acui_title.dart';

class _TitleTab extends StatelessWidget {
  const _TitleTab({required this.title, required this.style});

  final String title;
  final _TitleStyle style;

  @override
  Widget build(BuildContext context) {
    final f = style.fontSize;
    final cut = f * 0.9;
    return Padding(
      padding: EdgeInsets.only(bottom: f * 0.3),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipPath(
            clipper: _TabClipper(cut: cut),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [style.front, acuiDarken(style.front, 0.05)],
                ),
              ),
              child: SizedBox(
                height: f * 2,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    f * 1.5,
                    0,
                    f * 1.5 + cut * 0.2,
                    0,
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    widthFactor: 1,
                    child: Text(title, maxLines: 1, style: style.labelStyle()),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: CustomPaint(
              size: Size(cut, cut),
              painter: _CornerFoldPainter(color: style.fold),
            ),
          ),
        ],
      ),
    );
  }
}
