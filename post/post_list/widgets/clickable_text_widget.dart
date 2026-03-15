import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

/// Widget that displays text with clickable links and phone numbers
class ClickableTextWidget extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow? overflow;
  final Color? linkColor;
  final Color? phoneColor;

  const ClickableTextWidget({
    Key? key,
    required this.text,
    this.style,
    this.maxLines,
    this.overflow,
    this.linkColor,
    this.phoneColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final defaultStyle = style ?? Theme.of(context).textTheme.bodyMedium;
    final linkStyleColor = linkColor ?? Theme.of(context).colorScheme.primary;
    final phoneStyleColor = phoneColor ?? Theme.of(context).colorScheme.primary;

    final matches = TextLinkUtils.detectLinksAndPhones(text);

    if (matches.isEmpty) {
      // No links or phones found, return plain text
      return Text(
        text,
        style: defaultStyle,
        maxLines: maxLines,
        overflow: overflow,
      );
    }

    // Build TextSpan with clickable links and phone numbers
    List<TextSpan> spans = [];
    int lastIndex = 0;

    for (final match in matches) {
      // Add text before the match
      if (match.start > lastIndex) {
        spans.add(TextSpan(
          text: text.substring(lastIndex, match.start),
          style: defaultStyle,
        ));
      }

      // Add the clickable match
      if (match.isPhoneNumber) {
        spans.add(TextSpan(
          text: match.text,
          style: defaultStyle?.copyWith(
            color: phoneStyleColor,
            decoration: TextDecoration.underline,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () => _onPhoneTap(context, match.text),
        ));
      } else if (match.isUrl) {
        spans.add(TextSpan(
          text: match.text,
          style: defaultStyle?.copyWith(
            color: linkStyleColor,
            decoration: TextDecoration.underline,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () => _onUrlTap(context, match.text),
        ));
      }

      lastIndex = match.end;
    }

    // Add remaining text after the last match
    if (lastIndex < text.length) {
      spans.add(TextSpan(
        text: text.substring(lastIndex),
        style: defaultStyle,
      ));
    }

    return Text.rich(
      TextSpan(children: spans),
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  void _onPhoneTap(BuildContext context, String phoneNumber) {
    final formattedPhone = TextLinkUtils.formatPhoneForDial(phoneNumber);
    Get.dialog(
      CommonConfirmationDialog(
        iconAssetCustom: AppAsset.callIc,
        title: S.of(context).doYouWantToCall(formattedPhone),
        type: DialogType.warning,
        isShowCancelButton: true,
        confirmTitle: S.of(context).call,
        cancelTitle: S.of(context).cancel,
        onYes: () async {
          bool isSuccess = await UrlUtils.openPhoneDialer(formattedPhone);
          if (!isSuccess) {
            Future.delayed(const Duration(milliseconds: 200), () {
              ToastMessage.error(
                context: Get.context!,
                message: S.current.cannotMakePhoneCall,
              ).show();
            });
          }
        },
      ),
    );
  }

  void _onUrlTap(BuildContext context, String url) {
    final formattedUrl = TextLinkUtils.formatUrlForOpen(url);
    UrlUtils.openUrl(formattedUrl);
  }
}

