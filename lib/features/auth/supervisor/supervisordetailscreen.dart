import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/supervisor/supervisor_exhibition_screen.dart';
import 'package:sem_group_new/theme/app_colors.dart';
import 'supervisor_modal.dart';

class SupervisorDetailScreen extends StatelessWidget {
  final SupervisorModel supervisor;

  const SupervisorDetailScreen({
    super.key,
    required this.supervisor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: CustomScrollView(
        slivers: [

          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,

            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF0D9488),
                      Color(0xFF0F766E),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [

                      CircleAvatar(
                        radius: 45,
                        backgroundColor:
                        Colors.white,
                        child: Text(
                          supervisor.fullName[0]
                              .toUpperCase(),
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight:
                            FontWeight.bold,
                            color:
                            AppColors.primary,
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        supervisor.fullName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        supervisor.role
                            .toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate:
              SliverChildListDelegate([
                _SectionCard(
                  title: "Profile Information",
                  children: [
                    _InfoTile(
                      "Full Name",
                      supervisor.fullName,
                    ),
                    _InfoTile(
                      "Mobile",
                      supervisor.mobileNumber,
                    ),
                    _InfoTile(
                      "Email",
                      supervisor.gmail,
                    ),
                    _InfoTile(
                      "Gender",
                      supervisor.gender,
                    ),
                    _InfoTile(
                      "Role",
                      supervisor.role,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                _SectionCard(
                  title: "Location",
                  children: [
                    _InfoTile(
                      "Address",
                      supervisor.address,
                    ),
                    _InfoTile(
                      "City",
                      supervisor.city,
                    ),
                    _InfoTile(
                      "State",
                      supervisor.state,
                    ),
                    _InfoTile(
                      "Country",
                      supervisor.country,
                    ),
                  ],
                ),

                // const SizedBox(height: 16),
                //
                // _SectionCard(
                //   title: "Status",
                //   children: [
                //     Container(
                //       padding:
                //       const EdgeInsets.all(12),
                //       decoration: BoxDecoration(
                //         color:
                //         supervisor.isApproved
                //             ? Colors.green
                //             .withOpacity(
                //             .08)
                //             : Colors.orange
                //             .withOpacity(
                //             .08),
                //         borderRadius:
                //         BorderRadius
                //             .circular(12),
                //       ),
                //       child: Row(
                //         children: [
                //           Icon(
                //             supervisor
                //                 .isApproved
                //                 ? Icons
                //                 .verified
                //                 : Icons
                //                 .pending,
                //             color: supervisor
                //                 .isApproved
                //                 ? Colors.green
                //                 : Colors.orange,
                //           ),
                //           const SizedBox(
                //               width: 10),
                //           Text(
                //             supervisor
                //                 .isApproved
                //                 ? "Approved Supervisor"
                //                 : "Pending Approval",
                //             style:
                //             const TextStyle(
                //               fontWeight:
                //               FontWeight
                //                   .w600,
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ],
                // ),

                const SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.only(bottom: 50),
                  child: ListTile(
                    leading: const Icon(Icons.event),
                    title: const Text("Exhibitions"),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SupervisorExhibitionsScreen(
                            supervisor: supervisor,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}



class _SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SectionCard({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight:
              FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;

  const _InfoTile(
      this.label,
      this.value,
      );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(
                color:
                AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value.isEmpty ? "-" : value,
              style: const TextStyle(
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}