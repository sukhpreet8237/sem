// import 'package:file_picker/file_picker.dart';
// import 'package:sem_group_new/features/auth/view/exhibition_detail_screen.dart';
//
// // In _pickAndUploadExcel():
// Future<void> _pickAndUploadExcel() async {
//   final result = await FilePicker.pickFiles(
//     type: FileType.custom,
//     allowedExtensions: ['xlsx'],
//   );
//
//   if (result == null || result.files.single.path == null) return;
//
//   setState(() => _uploading = true);
//
//   try {
//     await ExhibitionRepository()
//         .uploadExcelClients(result.files.single.path!);
//
//     AppToast.success("Excel uploaded successfully");
//
//     ref.refresh(exhibitionClientsProvider(widget.id));
//   } catch (e) {
//     AppToast.error("Upload failed");
//   } finally {
//     if (mounted) setState(() => _uploading = false);
//   }
// }