  import 'package:flutter/material.dart';
  import 'package:sem_group_new/features/auth/model/transport_letter_model.dart';

  class Letterpage extends StatelessWidget {
    final TransportLetterModel data;
    final bool isIncoming;

    const Letterpage({super.key, required this.data, this.isIncoming = false,});

    @override
    Widget build(BuildContext context) {


      final outgoingSubject = "Permission for the carrying Exhibition Material to ";
      final IncomingSubject = "Intimation for return of Exhibition Material after exhibition of ";

      final FirstOutgoing = "You are requested to permit the carrying used/Exhibition/Conference Material & Display"
          "such as for the Exhibition Named";

      final FirstIncoming = "This is to inform you that exhibition material,display items, and conference goods which were"
          "earlier transported for display purpose to ";

      final OnlyIncoming = "are now being returned back after completion of the exhibition.";

      final outgoingText =
          "The material will be back after Exhibition is over and all these materials are ONLY for display basis,"
          " NOT FOR SALE & as such it does not attract sales tax, octroi duty or any such other applicable duty. "
          "Kindly permit these material and oblige.";

      final incomingText =
          "The inward movement of goods is only a return of the same material sent earlier for exhibition purposes. "
          "These goods were not sold, not transferred, and no supply has taken place during the exhibition all these "
          "materials are ONLY for display. Hence, this movement does not attract GST, in accordance with Rule 55 of the CGST Rules, 2017, "
          "and is being carried under Delivery Challan. We kindly request you to allow the inward movement of the above-mentioned goods.";

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // 🔥 IMPORTANT
        children: [
          Image.asset("assets/images/sem_pdf_header.png", height: 80),

          const SizedBox(height: 10),

          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "Date: ${data.issuedDate}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 20),

          const Center(
            child: Text(
              "TO WHOM IT MAY CONCERN",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
              ),
            ),
          ),

          const SizedBox(height: 20),

          RichText(
            text: TextSpan(
              style: const TextStyle(
                color: Colors.black,
                fontSize: 12,
                height: 1.6,
              ),

              children: [

                const TextSpan(
                  text: "Subject: ",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                TextSpan(
                  text: isIncoming
                      ? IncomingSubject
                      : outgoingSubject,
                ),

                TextSpan(
                  text: data.ExhibitionName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const TextSpan(
                  text: " From: ",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                TextSpan(
                  text: data.ExhibitionDate,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const TextSpan(
                  text: " To: ",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                TextSpan(
                  text: isIncoming
                      ? data.ExhibitionEndDate
                      : data.ExhibitionEndingDate,

                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                // const TextSpan(
                //   text: ")",
                // ),
              ],
            ),
          ),


          // RichText(
          //   text: TextSpan(
          //     style: const TextStyle(color: Colors.black, fontSize: 12),
          //     children: [
          //       const TextSpan(
          //         text: "Subject: ",
          //         style: TextStyle(fontWeight: FontWeight.bold),
          //       ),
          //        TextSpan(
          //         text: isIncoming ? IncomingSubject : outgoingSubject,
          //       //  isIncoming ? incomingText : outgoingText,
          //        // "Permission for the carrying Exhibition Material to ",
          //       ),
          //       TextSpan(
          //         text: data.ExhibitionName,
          //         style: const TextStyle(fontWeight: FontWeight.bold),
          //       ),
          //     ],
          //   ),
          // ),

          const SizedBox(height: 16),

          const Text(
            "Respected Sir/Madam,",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),


          Text(

            isIncoming

                ? "$FirstIncoming ${data.ExhibitionName}, "
                "scheduled to be held at ${data.Venue}, "
                "${data.ExhibitionDate} to ${data.ExhibitionEndDate}. "
                "$OnlyIncoming"

                : "$FirstOutgoing ${data.ExhibitionName}, "
                "scheduled to be held at ${data.Venue}, "
                "${data.ExhibitionDate} to ${data.ExhibitionEndingDate}.",

            style: const TextStyle(
              height: 1.8,
            ),
          ),

          // Text(
          //   "You are requested to permit the carrying used/Exhibition/Conference "
          //       "Material & Display such as for the Exhibition named ${data.ExhibitionName}, "
          //       "scheduled to be held ${data.Venue},${data.ExhibitionDate} to ${isIncoming ? data.ExhibitionEndDate : data.ExhibitionEndingDate}",
          //   style: const TextStyle(height: 1.8),
          // ),

          const SizedBox(height: 16),

          Text(
            isIncoming ? incomingText : outgoingText,
            style: const TextStyle(height: 1.8),
          ),

          // const Text(
          //   "The material will be back after Exhibition is over and all these "
          //       "materials are ONLY for display basis, NOT FOR SALE & as such it does "
          //       "not attract sales tax, octroi duty or any such other applicable duty. "
          //       "Kindly permit this materials and oblige.",
          //   style: TextStyle(height: 1.8),
          // ),

          const SizedBox(height: 30),

          Text(
            "Exhibition: ${data.ExhibitionName}",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          // Text(
          //   "Venue: ${data.Venue}",
          //   style: const TextStyle(fontWeight: FontWeight.bold),
          // ),

          Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Text(

                "Venue: ${data.Venue}",

                style: const TextStyle(
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              /// SHOW ONLY FOR INCOMING
              if (isIncoming) ...[

                const SizedBox(height: 6),

                Text(

                  "Return Venue: ${data.ReturnVenue}",

                  style: const TextStyle(

                    fontWeight:
                    FontWeight.bold,

                    color: Colors.red,
                  ),
                ),
              ],
            ],
          ),


          Text(
              "Exhibition Date: ${data.ExhibitionDate} to ${isIncoming ? data.ExhibitionEndDate : data.ExhibitionEndingDate}"
          ),

          // Text(
          //   "Exhibition Date: ${data.ExhibitionDate} - ${data.ExhibitionEndDate}",
          //   style: const TextStyle(fontWeight: FontWeight.bold),
          // ),
          Text(
            "GSTN Number: ${data.gstNumber}",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            "Vehicle No: ${data.vehicleNo}",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 40),

          Image.asset("assets/images/pdf_signature.png", height: 80),
          const Text("Thanks & Regards"),

          const SizedBox(height: 40), // ✅ instead of Spacer

          Image.asset(
            "assets/images/footer_pdf.png",
            height: 60,
            fit: BoxFit.fill,
          ),
        ],
      );
    }
  }
