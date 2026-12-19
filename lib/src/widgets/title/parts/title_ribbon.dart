part of '../acui_title.dart';

class _TitleRibbon extends StatelessWidget {
  const _TitleRibbon({required this.title, required this.style});

  final String title;
  final _TitleStyle style;

  @override
  Widget build(BuildContext context) {
    final f = style.fontSize;
    return Padding(
      padding: EdgeInsets.only(bottom: f * 0.45, right: f * 0.05),
      child: SizedBox(
        height: f * 2,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned(
              left: -f * 0.6,
              bottom: -f * 0.4,
              width: f * 1.7,
              height: f * 1.7,
              child: CustomPaint(
                painter: _WingPainter(color: style.back, left: true),
              ),
            ),
            Positioned(
              right: -f * 0.6,
              bottom: -f * 0.4,
              width: f * 1.7,
              height: f * 1.7,
              child: CustomPaint(
                painter: _WingPainter(color: style.back, left: false),
              ),
            ),
            Positioned(
              left: f * 0.05,
              bottom: -f * 0.45,
              width: f * 0.95,
              height: f * 0.45,
              child: CustomPaint(
                painter: _FoldPainter(color: style.fold, left: true),
              ),
            ),
            Positioned(
              right: f * 0.05,
              bottom: -f * 0.45,
              width: f * 0.95,
              height: f * 0.45,
              child: CustomPaint(
                painter: _FoldPainter(color: style.fold, left: false),
              ),
            ),
            Positioned.fill(
              left: f * 0.1,
              right: f * 0.1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(f * 0.2),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [style.front, acuiDarken(style.front, 0.06)],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                f * 1.6,
                f * 0.11,
                f * 1.6,
                f * 0.03,
              ),
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: style.labelStyle(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
