// import 'package:flutter/material.dart';
// import 'package:locate_your_dentist/common_widgets/color_code.dart';
// import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
// import 'package:flutter_quill/flutter_quill.dart' as quill;
// import 'package:rich_editor/rich_editor.dart';
// import 'package:flutter_quill/flutter_quill.dart' hide Text;
//
// class PrivacyPolicy extends StatefulWidget {
//   const PrivacyPolicy({super.key});
//
//   @override
//   State<PrivacyPolicy> createState() => _PrivacyPolicyState();
// }
//
// class _PrivacyPolicyState extends State<PrivacyPolicy> {
//   //final quill.QuillController _controller = quill.QuillController.basic();
//   final ScrollController _scrollController = ScrollController();
//   final FocusNode _focusNode = FocusNode();
//   final quill.QuillController _controller = quill.QuillController.basic();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         automaticallyImplyLeading: true,
//         iconTheme: const IconThemeData(color: AppColors.white),
//         title: Text(
//           'Privacy Policy',
//           style: AppTextStyles.headline(context, color: AppColors.white),
//         ),
//         backgroundColor: AppColors.primary,
//       ),
//       body: Column(
//         children: [
//           // quill.QuillToolbar.basic(controller: _controller),
//           // Expanded(
//           //   child: quill.QuillEditor(
//           //     controller: _controller,
//           //     scrollController: _scrollController,
//           //     scrollable: true,
//           //     focusNode: _focusNode,
//           //     autoFocus: false,
//           //     readOnly: false,
//           //     expands: true,
//           //     padding: const EdgeInsets.all(16),
//           //   ),
//           // ),
//         quill.QuillEditor(
//         controller: _controller,
//         focusNode: _focusNode,
//         scrollController: ScrollController(),
//         scrollable: true,
//         padding: EdgeInsets.all(10),
//         readOnly: false,
//         expands: false,
//         autoFocus: true,
//        // embedBuilders: defaultEmbedBuildersWeb,
//        // customStyles: DefaultStyles.getInstance(),
//       ),
//
//       QuillToolbar.basic(
//       controller: _controller,
//       showAlignmentButtons: true,
//       multiRowsDisplay: false,
//     )
//
//         ],
//       ),
//     );
//   }
// }
