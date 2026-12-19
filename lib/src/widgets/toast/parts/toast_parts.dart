part of '../acui_toast.dart';

/// Maps a toast type to its semantic notice tone.
ACUINoticeTone toastToneFor(ACUIToastType type) {
  switch (type) {
    case ACUIToastType.success:
      return ACUINoticeTone.success;
    case ACUIToastType.error:
      return ACUINoticeTone.error;
    case ACUIToastType.warning:
      return ACUINoticeTone.warning;
    case ACUIToastType.info:
      return ACUINoticeTone.info;
  }
}

/// Initial slide offset for a toast entering from [position].
double toastSlideBegin(ACUIToastPosition position) {
  switch (position) {
    case ACUIToastPosition.top:
      return -50;
    case ACUIToastPosition.center:
      return 0;
    case ACUIToastPosition.bottom:
      return 50;
  }
}
