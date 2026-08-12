import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/exhibition_summary_model.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/summary_viewmodel/exhibition_summary_viewmodel.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/client_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/client_total_cards.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/exhibition_date_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/exhibition_header.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/exhibition_info_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/exhibition_location_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/exhibition_overview_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/exhibition_statistics_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/exhibition_summmary_chips.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/incoming_challan_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/labour_person_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/labour_total_cards.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/notes_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/exhibition_outgoing_challan_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/overall_summary_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/product_loss_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/supervisor_person_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/supervisor_total_cards.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/transporter_person_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/transporter_total_cards.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/vendoor_expense_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/vendor_person_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/vendor_total_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/warehouse_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/exhibitions/warehouse_total_cards.dart';

class ExhibitionSummaryScreen extends ConsumerWidget {
  final String exhibitionId;

  const ExhibitionSummaryScreen({
    super.key,
    required this.exhibitionId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary =
    ref.watch(exhibitionSummaryProvider(exhibitionId));

    return Scaffold(
      appBar: AppBar(
        title: const Text("Exhibition Summary"),
      ),
      body: summary.when(
        loading: () =>
        const Center(child: CircularProgressIndicator()),

        error: (e, _) =>
            Center(child: Text(e.toString())),

        data: (data) {
          return RefreshIndicator(
            onRefresh: () async =>
                ref.invalidate(exhibitionSummaryProvider(exhibitionId)),
            child: ListView(
            padding: const EdgeInsets.all(16),
            children: [

              //_buildExhibitionCard(data),

              ExhibitionHeader(
                exhibition: data.exhibition,
              ),

              const SizedBox(height: 16),

              ExhibitionInfoCard(
                exhibition: data.exhibition,
              ),

              const SizedBox(height: 16),

              ExhibitionDateCard(
                exhibition: data.exhibition,
              ),

              const SizedBox(height: 16),

              ExhibitionLocationCard(
                exhibition: data.exhibition,
              ),

              const SizedBox(height: 16),

              ExhibitionStatisticsCard(
                data: data,
              ),

              // ExhibitionStatisticsCard(data: data),

              const SizedBox(height: 16),

              ExhibitionSummaryChips(data: data),

              const SizedBox(height: 16),

              ExhibitionOverviewCard(
                exhibition: data.exhibition,
              ),

              const SizedBox(height: 16),

              WarehouseTotalsCard(
                totals: data.warehouseProducts.totals,
              ),

              const SizedBox(height: 16),

              ...data.warehouseProducts.byWarehouse.map(
                    (warehouse) => WarehouseCard(
                  warehouse: warehouse,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Outgoing Challans",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              ...data.warehouseProducts.outgoingChallans.map(
                    (challan) => OutgoingChallanCard(
                  challan: challan,
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                "Incoming Challans",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              ...data.warehouseProducts.incomingChallans.map(
                    (challan) => IncomingChallanCard(
                  challan: challan,
                ),
              ),
           //   _buildWarehouseCard(data),

              const SizedBox(height: 16),

              LabourTotalsCard(
                totals: data.labour.totals,
              ),

              const SizedBox(height: 20),

              ...data.labour.people.map(
                    (person) => LabourPersonCard(
                  person: person,
                ),
              ),

              const SizedBox(height: 24),

              TransporterTotalsCard(
                totals: data.transporter.totals,
              ),

              const SizedBox(height: 16),

              ...data.transporter.people.map(
                    (person) => TransporterPersonCard(
                  person: person,
                ),
              ),

              const SizedBox(height: 24),

              VendorTotalsCard(
                totals: data.vendor.totals,
              ),

              ...data.vendor.people.map(
                    (person) => VendorPersonCard(
                  person: person,
                ),
              ),

              SupervisorTotalsCard(
                totals: data.supervisor.totals,
              ),

              const SizedBox(height: 16),

              ...data.supervisor.people.map(
                    (person) => SupervisorPersonCard(
                  person: person,
                ),
              ),

              const SizedBox(height:24),

              ClientTotalsCard(
                totals: data.client.totals,
              ),

              const SizedBox(height:16),

              ...data.client.clients.map(
                    (client) => ClientCard(
                  client: client,
                ),
              ),

              const SizedBox(height: 24),

              OverallSummaryCard(
                overall: data.overall,
              ),

              // const SizedBox(height: 20),
              //
              // VendorExpenseCard(
              //   vendorExpense: data.overall.vendorExpense,
              // ),

              const SizedBox(height: 20),

              ProductLossCard(
                productLoss: data.overall.productLossUnits,
              ),

              const SizedBox(height: 20),

              NotesCard(
                notes: data.overall.notes,
              ),

             // _buildLabourCard(data),

              // const SizedBox(height: 16),
              //
              // _buildTransporterCard(data),
              //
              // const SizedBox(height: 16),
              //
              // _buildSupervisorCard(data),
              //
              // const SizedBox(height: 16),
              //
              // _buildClientCard(data),
              //
              // const SizedBox(height: 16),
              //
              // _buildOverallCard(data),

            ],
          ),
          );
        },
      ),
    );
  }

  Widget _buildExhibitionCard(ExhibitionSummaryModel data) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Exhibition",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Divider(),

            Text("Name : ${data.exhibition.name}"),
            Text("Venue : ${data.exhibition.venue}"),
            Text("Organiser : ${data.exhibition.organiser}"),
            Text("Country : ${data.exhibition.country}"),
            Text("State : ${data.exhibition.state}"),
            Text("City : ${data.exhibition.city}"),

          ],
        ),
      ),
    );
  }

  Widget _buildWarehouseCard(ExhibitionSummaryModel data) {
    final totals = data.warehouseProducts.totals;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Warehouse",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const Divider(),

            Text("Total Sent : ${totals.totalSent}"),
            Text("Returned : ${totals.totalReturned}"),
            Text("Lost : ${totals.totalLost}"),
            Text("Dead : ${totals.totalDead}"),
            Text("Pending : ${totals.stillPending}"),

          ],
        ),
      ),
    );
  }

  Widget _buildLabourCard(ExhibitionSummaryModel data) {
    final totals = data.labour.totals;

    return Card(
      child: ListTile(
        title: const Text("Labour"),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("Deal : ₹${totals.dealAmount}"),
            Text("Recorded : ₹${totals.expenseAmount}"),
            Text("Pending : ₹${totals.pendingAmount}"),

          ],
        ),
      ),
    );
  }

  Widget _buildTransporterCard(ExhibitionSummaryModel data) {
    final totals = data.transporter.totals;

    return Card(
      child: ListTile(
        title: const Text("Transporter"),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("Deal : ₹${totals.dealAmount}"),
            Text("Recorded : ₹${totals.expenseAmount}"),
            Text("Pending : ₹${totals.pendingAmount}"),

          ],
        ),
      ),
    );
  }

  Widget _buildSupervisorCard(ExhibitionSummaryModel data) {
    final totals = data.supervisor.totals;

    return Card(
      child: ListTile(
        title: const Text("Supervisor"),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("Deal : ₹${totals.dealAmount}"),
            Text("Recorded : ₹${totals.expenseAmount}"),
            Text("Pending : ₹${totals.pendingAmount}"),

          ],
        ),
      ),
    );
  }

  Widget _buildClientCard(ExhibitionSummaryModel data) {
    final totals = data.client.totals;

    return Card(
      child: ListTile(
        title: const Text("Client"),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("Deal : ₹${totals.totalDealAmount}"),
            Text("Paid : ₹${totals.totalPaid}"),
            Text("Remaining : ₹${totals.totalRemaining}"),

          ],
        ),
      ),
    );
  }

  Widget _buildOverallCard(ExhibitionSummaryModel data) {
    final overall = data.overall;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Overall Summary",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const Divider(),

            Text("Revenue Billed : ₹${overall.revenueBilled}"),
            Text("Revenue Collected : ₹${overall.revenueCollected}"),
            Text("Expense Agreed : ₹${overall.expenseAgreed}"),
            Text("Expense Recorded : ₹${overall.expenseRecorded}"),
            Text("Projected Profit : ₹${overall.profitProjected}"),
            Text("Actual Profit : ₹${overall.profitActual}"),

          ],
        ),
      ),
    );
  }
}