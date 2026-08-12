import 'package:flutter/material.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/incoming_challan_summary_screen.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/outgoing_challan_summary_screen.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/project_summary_screen.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/selection_screen.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/view/summary_screen.dart';
import '../model/summary_module.dart';
import '../widgets/module_card.dart';

class SummaryDashboardScreen extends StatelessWidget {
  SummaryDashboardScreen({super.key});



  @override
  Widget build(BuildContext context) {


    final width = MediaQuery.of(context).size.width;

    final crossAxisCount = width > 700 ? 3 : 2;

    final childAspectRatio = width < 360
        ? 0.65
        : width < 400
        ? 0.72
        : 0.80;

    late final List<SummaryModule> modules = [
      SummaryModule(
        title: "Exhibition",
        subtitle: "View exhibition summary",
        icon: Icons.festival,
        color: Colors.teal,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SelectionScreen(
                title: "Exhibition",
              ),
            ),
          );
        },
      ),
      SummaryModule(
        title: "Warehouse",
        subtitle: "Warehouse report",
        icon: Icons.warehouse,
        color: Colors.orange,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SelectionScreen(
                title: "Warehouse",
              ),
            ),
          );
        },
      ),
      SummaryModule(
        title: "Client",
        subtitle: "Client summary",
        icon: Icons.people,
        color: Colors.blue,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SelectionScreen(
                title: "Client",
              ),
            ),
          );
        },
      ),
      SummaryModule(
        title: "Labour",
        subtitle: "Labour report",
        icon: Icons.engineering,
        color: Colors.green,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SelectionScreen(
                title: "Labour",
              ),
            ),
          );
        },
      ),
      SummaryModule(
        title: "Vendor",
        subtitle: "Vendor summary",
        icon: Icons.store,
        color: Colors.purple,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SelectionScreen(
                title: "Vendor",
              ),
            ),
          );
        },
      ),
      SummaryModule(
        title: "Supervisor",
        subtitle: "Supervisor summary",
        icon: Icons.supervisor_account,
        color: Colors.red,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SelectionScreen(
                title: "Supervisor",
              ),
            ),
          );
        },
      ),
      SummaryModule(
        title: "Transporter",
        subtitle: "Transport report",
        icon: Icons.local_shipping,
        color: Colors.indigo,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SelectionScreen(
                title: "Transporter",
              ),
            ),
          );
        },
      ),

      SummaryModule(
        title: "Incoming Challan",
        subtitle: "Monthly summary",
        icon: Icons.call_received,
        color: Colors.green,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const IncomingChallanSummaryScreen(),
            ),
          );
        },
      ),

      SummaryModule(
        title: "Outgoing Challan",
        subtitle: "Monthly summary",
        icon: Icons.call_made,
        color: Colors.deepOrange,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const OutgoingChallanSummaryScreen(),
            ),
          );
        },
      ),


      SummaryModule(
        title: "Project",
        subtitle: "Monthly project summary",
        icon: Icons.analytics,
        color: Colors.brown,
        onTap: () {
          final now = DateTime.now();

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProjectSummaryScreen(
                year: now.year,
                month: now.month,
              ),
            ),
          );
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Summary Dashboard"),
        centerTitle: true,
      ),
      // body: GridView.builder(
      //   padding: const EdgeInsets.all(16),
      //   itemCount: modules.length,
      //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      //     crossAxisCount: 2,
      //     crossAxisSpacing: 15,
      //     mainAxisSpacing: 15,
      //     childAspectRatio: 0.9,
      //   ),
      //   itemBuilder: (context, index) {
      //     final module = modules[index];
      //
      //     return ModuleCard(
      //       title: module.title,
      //       subtitle: module.subtitle,
      //       icon: module.icon,
      //       color: module.color,
      //       onTap: module.onTap,
      //     );
      //   },
      // ),


        body: GridView.builder(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(context).padding.bottom + 24,
          ),
          itemCount: modules.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: childAspectRatio,
          ),
      itemBuilder: (context, index) {
        final module = modules[index];
        return ModuleCard(
          title: module.title,
          subtitle: module.subtitle,
          icon: module.icon,
          color: module.color,
          onTap: module.onTap,
        );
      },
    )

    );
  }
}