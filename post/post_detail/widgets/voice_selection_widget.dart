import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class VoiceSelectionWidget extends StatelessWidget {
  final TtsVoice currentVoice;
  final Function(TtsVoice) onVoiceSelected;

  const VoiceSelectionWidget(
      {super.key, required this.currentVoice, required this.onVoiceSelected});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: AppProperties.itemSpaceMedium),
      itemCount: TtsVoice.values.length,
      itemBuilder: (context, index) {
        final voice = TtsVoice.values[index];
        return GestureDetector(
          onTap: () {
            onVoiceSelected(voice);
          },
          child: _buildVoiceItem(
            context: context,
            currentVoice: currentVoice,
            voice: voice,
          ),
        );
      },
    );
  }

  Widget _buildVoiceItem({
    required BuildContext context,
    required TtsVoice voice,
    required TtsVoice currentVoice,
  }) {
    final bool isSelected = voice == currentVoice;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
          horizontal: AppProperties.itemSpaceMedium, vertical: 10),
      margin: const EdgeInsets.only(bottom: AppProperties.lineSpace),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppProperties.smallSpace),
        color: isSelected
            ? context.appColors.primary.shade300
            : Theme.of(context).scaffoldBackgroundColor,
      ),
      child: Text(
        voice.displayName(context),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isSelected
                  ? context.appColors.surfaceWhite
                  : Theme.of(context).textTheme.bodyMedium?.color,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
      ),
    );
  }
}
