import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import 'package:sem_group_new/features/auth/viewmodel/transport_letter_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/transport_letter_pdf.dart';

//   class PdfActionButtons extends ConsumerWidget{
//     const PdfActionButtons({super.key});
//
//     @override
//     Widget build(BuildContext context, WidgetRef ref) {
//       return Row(
//         children: [
//
//           IconButton(
//             icon: const Icon(Icons.download),
//             onPressed:  () async {
//               final data = ref.read(transportLetterProvider);
//               final pdf = await TransportLetterPdf.generate(data!);
//               await Printing.sharePdf(bytes: await pdf.save(),
//               filename: "Transport_Letter.pdf");
//             },
//           ),
//           IconButton(
//             icon: const Icon(Icons.print),
//             onPressed: () async {
//               final data = ref.read(transportLetterProvider);
//               final pdf = await TransportLetterPdf.generate(data!);
//               await Printing.layoutPdf(onLayout: (_) => pdf.save(),);
//             },
//           )
//         ],
//       );
//     }
// }

class PdfActionButtons extends ConsumerWidget {
  final bool isIncoming;

  const PdfActionButtons({super.key, required this.isIncoming});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.download),
          onPressed: () async {
            final data = ref.read(transportLetterProvider);

            final pdf = await TransportLetterPdf.generate(
              data!,
              isIncoming: isIncoming,
            );

            await Printing.sharePdf(
              bytes: await pdf.save(),
              filename: "Transport_Letter.pdf",
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.print),
          onPressed: () async {
            final data = ref.read(transportLetterProvider);

            final pdf = await TransportLetterPdf.generate(
              data!,
              isIncoming: isIncoming,
            );

            await Printing.layoutPdf(
              onLayout: (_) => pdf.save(),
            );
          }
        )
      ],
    );
  }
}