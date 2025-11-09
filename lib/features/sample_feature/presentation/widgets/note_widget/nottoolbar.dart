import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:notista/core/constants/colors.dart';

class NoteToolbar extends StatelessWidget {
  const NoteToolbar({
    required this.controller,
    super.key,
  });

  final QuillController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      child: QuillSimpleToolbar(
        controller: controller,
        config: QuillSimpleToolbarConfig(
          decoration: BoxDecoration(
            color: MyColors.textDarkSecondary,
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(2, 2),
              ),
            ],
          ),
          color: MyColors.secondaryLight,
          multiRowsDisplay: false,
          toolbarSectionSpacing: 8,
          showUndo: true,
          showRedo: true,
          showBoldButton: true,
          showItalicButton: true,
          showUnderLineButton: true,
          showStrikeThrough: true,
          showColorButton: true,
          showBackgroundColorButton: true,
          showClearFormat: true,
          showListNumbers: true,
          showListBullets: true,
          showSearchButton: true,
          showDirection: false,
          showAlignmentButtons: false,
          showFontFamily: false,
          showCodeBlock: false,
          showIndent: false,
          showHeaderStyle: false,
          showLink: false,
          customButtons: [
            QuillToolbarCustomButtonOptions(
              icon: const Icon(Icons.ac_unit),
              onPressed: () {
                debugPrint('Snowflake 1 pressed');
              },
            ),
            QuillToolbarCustomButtonOptions(
              icon: const Icon(Icons.star),
              onPressed: () {
                debugPrint('Star pressed');
              },
            ),
            QuillToolbarCustomButtonOptions(
              icon: const Icon(Icons.lightbulb),
              onPressed: () {
                debugPrint('Idea pressed');
              },
            ),
          ],
        ),
      ),
    );
  }
}
