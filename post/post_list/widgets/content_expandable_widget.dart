import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class ContentExpandableText extends StatefulWidget {
  final String content;
  final int trimLines;
  final List<String>? hashtags;
  final CategoryEmbeddedModel? category;

  const ContentExpandableText({
    super.key,
    required this.content,
    this.hashtags,
    this.category,
    this.trimLines = 2,
  });

  @override
  State<ContentExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ContentExpandableText> {
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final defaultStyle = Theme.of(context).textTheme.bodyMedium;
      final linkStyle =
          defaultStyle?.copyWith(color: context.appColors.grey.shade500);

      final span = TextSpan(
        text: widget.content,
        style: Theme.of(context).textTheme.bodyMedium,
      );

      final tp = TextPainter(
        text: span,
        maxLines: widget.trimLines,
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: constraints.maxWidth);

      final isOverflow = tp.didExceedMaxLines;

      if (!isOverflow) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.content, style: defaultStyle),
            PostHashtagWidget(
              hashTags: widget.hashtags,
            ),
            if (widget.category != null) ...[
              const Space(),
              PostCategoryWidget(
                category: widget.category?.name ?? 'N/A',
              ),
            ],
          ],
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.content,
            style: defaultStyle,
            maxLines: isExpanded ? null : widget.trimLines,
            overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          ),
          if (isExpanded) ...[
            PostHashtagWidget(
              hashTags: widget.hashtags,
            ),
            if (widget.category != null) ...[
              const Space(),
              PostCategoryWidget(
                category: widget.category?.name ?? 'N/A',
              ),
            ],
          ],
          const SizedBox(height: 2),
          GestureDetector(
            onTap: () => setState(() => isExpanded = !isExpanded),
            child: Text(
              isExpanded ? S.of(context).seeLess : S.of(context).seeMore,
              style: linkStyle,
            ),
          ),
        ],
      );
    });
  }
}
