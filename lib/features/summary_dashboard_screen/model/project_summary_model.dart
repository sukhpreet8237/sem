class ProjectSummaryModel {
  final bool success;
  final ProjectFilter filter;
  final ProjectSummaryData data;
  final List<String> notes;

  const ProjectSummaryModel({
    required this.success,
    required this.filter,
    required this.data,
    required this.notes,
  });

  factory ProjectSummaryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectSummaryModel(
      success: json["success"] ?? false,

      filter: ProjectFilter.fromJson(
        Map<String, dynamic>.from(
          json["filter"] ?? {},
        ),
      ),

      data: ProjectSummaryData.fromJson(
        Map<String, dynamic>.from(
          json["data"] ?? {},
        ),
      ),

      notes: (json["notes"] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }
}

// ============================================================
// FILTER
// ============================================================

class ProjectFilter {
  final int year;
  final int month;
  final String monthName;

  const ProjectFilter({
    required this.year,
    required this.month,
    required this.monthName,
  });

  factory ProjectFilter.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectFilter(
      year: (json["year"] as num?)?.toInt() ?? 0,
      month: (json["month"] as num?)?.toInt() ?? 0,
      monthName:
      json["month_name"]?.toString() ?? "",
    );
  }
}

// ============================================================
// MAIN DATA
// ============================================================

class ProjectSummaryData {
  final ProjectExhibitions exhibitions;
  final ProjectRevenue revenue;
  final ProjectExpenses expenses;
  final ProjectProfit profit;
  final ProjectLogistics logistics;
  final ProjectNewClients newClients;
  final List<String> highlights;

  const ProjectSummaryData({
    required this.exhibitions,
    required this.revenue,
    required this.expenses,
    required this.profit,
    required this.logistics,
    required this.newClients,
    required this.highlights,
  });

  factory ProjectSummaryData.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectSummaryData(
      exhibitions: ProjectExhibitions.fromJson(
        Map<String, dynamic>.from(
          json["exhibitions"] ?? {},
        ),
      ),

      revenue: ProjectRevenue.fromJson(
        Map<String, dynamic>.from(
          json["revenue"] ?? {},
        ),
      ),

      expenses: ProjectExpenses.fromJson(
        Map<String, dynamic>.from(
          json["expenses"] ?? {},
        ),
      ),

      profit: ProjectProfit.fromJson(
        Map<String, dynamic>.from(
          json["profit"] ?? {},
        ),
      ),

      logistics: ProjectLogistics.fromJson(
        Map<String, dynamic>.from(
          json["logistics"] ?? {},
        ),
      ),

      newClients: ProjectNewClients.fromJson(
        Map<String, dynamic>.from(
          json["new_clients"] ?? {},
        ),
      ),

      highlights:
      (json["highlights"] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }
}

// ============================================================
// EXHIBITIONS
// ============================================================

class ProjectExhibitions {
  final List<ProjectExhibition> started;
  final List<ProjectExhibition> ended;
  final List<ProjectExhibition> active;

  const ProjectExhibitions({
    required this.started,
    required this.ended,
    required this.active,
  });

  factory ProjectExhibitions.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectExhibitions(
      started: (json["started"] as List? ?? [])
          .map(
            (e) => ProjectExhibition.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),

      ended: (json["ended"] as List? ?? [])
          .map(
            (e) => ProjectExhibition.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),

      active: (json["active"] as List? ?? [])
          .map(
            (e) => ProjectExhibition.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),
    );
  }
}

class ProjectExhibition {
  final String id;
  final String name;
  final String venue;
  final String startDate;
  final String endDate;
  final String state;
  final String city;

  const ProjectExhibition({
    required this.id,
    required this.name,
    required this.venue,
    required this.startDate,
    required this.endDate,
    required this.state,
    required this.city,
  });

  factory ProjectExhibition.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectExhibition(
      id: json["_id"]?.toString() ?? "",
      name: json["name"]?.toString() ?? "",
      venue: json["venue"]?.toString() ?? "",
      startDate:
      json["startDate"]?.toString() ?? "",
      endDate:
      json["endDate"]?.toString() ?? "",
      state: json["state"]?.toString() ?? "",
      city: json["city"]?.toString() ?? "",
    );
  }
}

// ============================================================
// REVENUE
// ============================================================

class ProjectRevenue {
  final num collected;
  final int paymentCount;
  final List<ProjectPayment> payments;

  const ProjectRevenue({
    required this.collected,
    required this.paymentCount,
    required this.payments,
  });

  factory ProjectRevenue.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectRevenue(
      collected:
      (json["collected"] as num?) ?? 0,

      paymentCount:
      (json["payment_count"] as num?)
          ?.toInt() ??
          0,

      payments:
      (json["payments"] as List? ?? [])
          .map(
            (e) => ProjectPayment.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),
    );
  }
}

class ProjectPayment {
  final String clientName;
  final String companyName;
  final String exhibitionName;
  final String field;
  final num amount;
  final String date;

  const ProjectPayment({
    required this.clientName,
    required this.companyName,
    required this.exhibitionName,
    required this.field,
    required this.amount,
    required this.date,
  });

  factory ProjectPayment.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectPayment(
      clientName:
      json["client_name"]?.toString() ?? "",

      companyName:
      json["company_name"]?.toString() ?? "",

      exhibitionName:
      json["exhibition_name"]?.toString() ?? "",

      field:
      json["field"]?.toString() ?? "",

      amount:
      (json["amount"] as num?) ?? 0,

      date:
      json["date"]?.toString() ?? "",
    );
  }
}

// ============================================================
// EXPENSES
// ============================================================

class ProjectExpenses {
  final num recorded;
  final num paid;
  final ProjectExpenseByCategory byCategory;

  const ProjectExpenses({
    required this.recorded,
    required this.paid,
    required this.byCategory,
  });

  factory ProjectExpenses.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectExpenses(
      recorded:
      (json["recorded"] as num?) ?? 0,

      paid:
      (json["paid"] as num?) ?? 0,

      byCategory:
      ProjectExpenseByCategory.fromJson(
        Map<String, dynamic>.from(
          json["by_category"] ?? {},
        ),
      ),
    );
  }

  // This is calculated because API no longer sends pending.
  num get pending => recorded - paid;
}

// ============================================================
// EXPENSE BY CATEGORY
// ============================================================

class ProjectExpenseByCategory {
  final ProjectExpenseCategory labour;
  final ProjectExpenseCategory transporter;
  final ProjectExpenseCategory supervisor;
  final ProjectExpenseCategory vendor;

  const ProjectExpenseByCategory({
    required this.labour,
    required this.transporter,
    required this.supervisor,
    required this.vendor,
  });

  factory ProjectExpenseByCategory.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectExpenseByCategory(
      labour: ProjectExpenseCategory.fromJson(
        Map<String, dynamic>.from(
          json["labour"] ?? {},
        ),
      ),

      transporter:
      ProjectExpenseCategory.fromJson(
        Map<String, dynamic>.from(
          json["transporter"] ?? {},
        ),
      ),

      supervisor:
      ProjectExpenseCategory.fromJson(
        Map<String, dynamic>.from(
          json["supervisor"] ?? {},
        ),
      ),

      vendor: ProjectExpenseCategory.fromJson(
        Map<String, dynamic>.from(
          json["vendor"] ?? {},
        ),
      ),
    );
  }
}

// ============================================================
// EXPENSE CATEGORY
// ============================================================

class ProjectExpenseCategory {
  final List<ProjectExpensePerson> people;
  final ProjectExpenseTotals totals;

  const ProjectExpenseCategory({
    required this.people,
    required this.totals,
  });

  factory ProjectExpenseCategory.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectExpenseCategory(
      people: (json["people"] as List? ?? [])
          .map(
            (e) => ProjectExpensePerson.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),

      totals: ProjectExpenseTotals.fromJson(
        Map<String, dynamic>.from(
          json["totals"] ?? {},
        ),
      ),
    );
  }
}

// ============================================================
// EXPENSE PERSON
// ============================================================

class ProjectExpensePerson {
  final String id;
  final String name;
  final List<String> exhibitions;

  final num recorded;
  final num paid;

  final List<ProjectExpensePurpose> purposes;

  const ProjectExpensePerson({
    required this.id,
    required this.name,
    required this.exhibitions,
    required this.recorded,
    required this.paid,
    required this.purposes,
  });

  factory ProjectExpensePerson.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectExpensePerson(
      id: json["id"]?.toString() ?? "",

      name:
      json["name"]?.toString() ?? "",

      exhibitions:
      (json["exhibitions"] as List? ?? [])
          .map((e) => e.toString())
          .toList(),

      recorded:
      (json["recorded"] as num?) ?? 0,

      paid:
      (json["paid"] as num?) ?? 0,

      purposes:
      (json["purposes"] as List? ?? [])
          .map(
            (e) =>
            ProjectExpensePurpose.fromJson(
              Map<String, dynamic>.from(e),
            ),
      )
          .toList(),
    );
  }

  // API doesn't send pending anymore.
  num get pending => recorded - paid;
}

// ============================================================
// EXPENSE PURPOSE
// ============================================================

class ProjectExpensePurpose {
  final String purpose;
  final num amount;

  const ProjectExpensePurpose({
    required this.purpose,
    required this.amount,
  });

  factory ProjectExpensePurpose.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectExpensePurpose(
      purpose:
      json["purpose"]?.toString() ?? "",

      amount:
      (json["amount"] as num?) ?? 0,
    );
  }
}

// ============================================================
// EXPENSE TOTALS
// ============================================================

class ProjectExpenseTotals {
  final num recorded;
  final num paid;

  const ProjectExpenseTotals({
    required this.recorded,
    required this.paid,
  });

  factory ProjectExpenseTotals.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectExpenseTotals(
      recorded:
      (json["recorded"] as num?) ?? 0,

      paid:
      (json["paid"] as num?) ?? 0,
    );
  }

  num get pending => recorded - paid;
}

// ============================================================
// PROFIT
// ============================================================

class ProjectProfit {
  final num actual;

  const ProjectProfit({
    required this.actual,
  });

  factory ProjectProfit.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectProfit(
      actual:
      (json["actual"] as num?) ?? 0,
    );
  }
}

// ============================================================
// LOGISTICS
// ============================================================

class ProjectLogistics {
  final ProjectOutgoing outgoing;
  final ProjectIncoming incoming;

  const ProjectLogistics({
    required this.outgoing,
    required this.incoming,
  });

  factory ProjectLogistics.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectLogistics(
      outgoing: ProjectOutgoing.fromJson(
        Map<String, dynamic>.from(
          json["outgoing"] ?? {},
        ),
      ),

      incoming: ProjectIncoming.fromJson(
        Map<String, dynamic>.from(
          json["incoming"] ?? {},
        ),
      ),
    );
  }
}

// ============================================================
// OUTGOING
// ============================================================

class ProjectOutgoing {
  final ProjectOutgoingTotals totals;
  final List<ProjectOutgoingChallan> challans;

  const ProjectOutgoing({
    required this.totals,
    required this.challans,
  });

  factory ProjectOutgoing.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectOutgoing(
      totals: ProjectOutgoingTotals.fromJson(
        Map<String, dynamic>.from(
          json["totals"] ?? {},
        ),
      ),

      challans:
      (json["challans"] as List? ?? [])
          .map(
            (e) =>
            ProjectOutgoingChallan.fromJson(
              Map<String, dynamic>.from(e),
            ),
      )
          .toList(),
    );
  }
}

class ProjectOutgoingTotals {
  final int totalChallans;
  final num totalQuantity;

  const ProjectOutgoingTotals({
    required this.totalChallans,
    required this.totalQuantity,
  });

  factory ProjectOutgoingTotals.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectOutgoingTotals(
      totalChallans:
      (json["total_challans"] as num?)
          ?.toInt() ??
          0,

      totalQuantity:
      (json["total_quantity"] as num?) ?? 0,
    );
  }
}

class ProjectOutgoingChallan {
  final String documentNumber;
  final String date;
  final String exhibitionName;
  final String fromWarehouseName;
  final String vehicleNo;
  final String transporterName;
  final int itemCount;
  final num totalQuantity;

  const ProjectOutgoingChallan({
    required this.documentNumber,
    required this.date,
    required this.exhibitionName,
    required this.fromWarehouseName,
    required this.vehicleNo,
    required this.transporterName,
    required this.itemCount,
    required this.totalQuantity,
  });

  factory ProjectOutgoingChallan.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectOutgoingChallan(
      documentNumber:
      json["document_number"]?.toString() ?? "",

      date:
      json["date"]?.toString() ?? "",

      exhibitionName:
      json["exhibition_name"]?.toString() ?? "",

      fromWarehouseName:
      json["from_warehouse_name"]?.toString() ??
          "",

      vehicleNo:
      json["vehicle_no"]?.toString() ?? "",

      transporterName:
      json["transporter_name"]?.toString() ?? "",

      itemCount:
      (json["item_count"] as num?)?.toInt() ?? 0,

      totalQuantity:
      (json["total_quantity"] as num?) ?? 0,
    );
  }
}

// ============================================================
// INCOMING
// ============================================================

class ProjectIncoming {
  final ProjectIncomingTotals totals;
  final List<ProjectIncomingChallan> challans;

  const ProjectIncoming({
    required this.totals,
    required this.challans,
  });

  factory ProjectIncoming.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectIncoming(
      totals: ProjectIncomingTotals.fromJson(
        Map<String, dynamic>.from(
          json["totals"] ?? {},
        ),
      ),

      challans:
      (json["challans"] as List? ?? [])
          .map(
            (e) =>
            ProjectIncomingChallan.fromJson(
              Map<String, dynamic>.from(e),
            ),
      )
          .toList(),
    );
  }
}

class ProjectIncomingTotals {
  final int totalChallans;
  final num totalQuantity;
  final num totalReceived;
  final num totalLost;
  final num totalDead;

  const ProjectIncomingTotals({
    required this.totalChallans,
    required this.totalQuantity,
    required this.totalReceived,
    required this.totalLost,
    required this.totalDead,
  });

  factory ProjectIncomingTotals.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectIncomingTotals(
      totalChallans:
      (json["total_challans"] as num?)
          ?.toInt() ??
          0,

      totalQuantity:
      (json["total_quantity"] as num?) ?? 0,

      totalReceived:
      (json["total_received"] as num?) ?? 0,

      totalLost:
      (json["total_lost"] as num?) ?? 0,

      totalDead:
      (json["total_dead"] as num?) ?? 0,
    );
  }
}

class ProjectIncomingChallan {
  final String documentNumber;
  final String date;
  final String exhibitionName;
  final String fromWarehouseName;
  final String vehicleNo;
  final String transporterName;
  final int itemCount;

  final num totalQuantity;
  final num totalReceived;
  final num totalLost;
  final num totalDead;

  const ProjectIncomingChallan({
    required this.documentNumber,
    required this.date,
    required this.exhibitionName,
    required this.fromWarehouseName,
    required this.vehicleNo,
    required this.transporterName,
    required this.itemCount,
    required this.totalQuantity,
    required this.totalReceived,
    required this.totalLost,
    required this.totalDead,
  });

  factory ProjectIncomingChallan.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectIncomingChallan(
      documentNumber:
      json["document_number"]?.toString() ?? "",

      date:
      json["date"]?.toString() ?? "",

      exhibitionName:
      json["exhibition_name"]?.toString() ?? "",

      fromWarehouseName:
      json["from_warehouse_name"]?.toString() ??
          "",

      vehicleNo:
      json["vehicle_no"]?.toString() ?? "",

      transporterName:
      json["transporter_name"]?.toString() ?? "",

      itemCount:
      (json["item_count"] as num?)?.toInt() ?? 0,

      totalQuantity:
      (json["total_quantity"] as num?) ?? 0,

      totalReceived:
      (json["total_received"] as num?) ?? 0,

      totalLost:
      (json["total_lost"] as num?) ?? 0,

      totalDead:
      (json["total_dead"] as num?) ?? 0,
    );
  }
}

// ============================================================
// NEW CLIENTS
// ============================================================

class ProjectNewClients {
  final int count;
  final List<ProjectNewClient> clients;

  const ProjectNewClients({
    required this.count,
    required this.clients,
  });

  factory ProjectNewClients.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectNewClients(
      count:
      (json["count"] as num?)?.toInt() ?? 0,

      clients:
      (json["clients"] as List? ?? [])
          .map(
            (e) => ProjectNewClient.fromJson(
          Map<String, dynamic>.from(e),
        ),
      )
          .toList(),
    );
  }
}

class ProjectNewClient {
  final String id;
  final String name;
  final String company;
  final String phone;

  const ProjectNewClient({
    required this.id,
    required this.name,
    required this.company,
    required this.phone,
  });

  factory ProjectNewClient.fromJson(
      Map<String, dynamic> json,
      ) {
    return ProjectNewClient(
      id: json["id"]?.toString() ?? "",
      name: json["name"]?.toString() ?? "",
      company: json["company"]?.toString() ?? "",
      phone: json["phone"]?.toString() ?? "",
    );
  }
}