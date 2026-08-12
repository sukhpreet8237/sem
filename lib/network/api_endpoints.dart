// class ApiEndpoints {
//   static const String baseUrl = "https://sem-group.vercel.app";
//
//   // Auth
//   static const String signup = "/signup";
//   static const String verifyOtp = "/otp";
//   static const String login = "/login";
//   static const String warehouse = "/warehouse";
//   static const addProduct = "/addproduct";
//   static String addProductToWarehouse(String warehouseId) =>
//       "/warehouse/$warehouseId/add-product";
// }



class ApiEndpoints {
  //static const String baseUrl = "https://sem-group.vercel.app";

 // static const String baseUrl = "http://187.127.135.28:8000";

  static const String baseUrl = "https://api.semgroup.in";

  // ================= AUTH =================
  static const String signup = "/signup";
  static const String verifyOtp = "/otp";
  static const String login = "/login";
  static const String forgotPassword = "/forgetpassword";
  static const String verifyForgotPassword = "/verifyforgetPassword";
  // ================= WAREHOUSE =================
  static const String warehouse = "/warehouse";
  /// GET products of a warehouse
  static String warehouseProducts(String warehouseId) =>
      "/warehouse/$warehouseId/products";


  /// ADD product to warehouse
  static String addProductToWarehouse(String warehouseId) => "/warehouse/$warehouseId/add-product";
  static const String transferProduct = "/transfer-product";

  // ================= PRODUCT =================
  static const String addProduct = "/addproduct";
  static String updateProduct(String productId) => "/updateproduct/$productId";

  // ================= CATEGORY =================
  static const String category = "/category";

  /// UPDATE / DELETE category
  static String categoryById(String categoryId) =>
      "/category/$categoryId";

 /// APi's endpoint for vendor
  static const String addVendor = "/addvendor";
  static const String getVendors = "/getvendor";

  static String updateVendor(String id) => "/updatevendor/$id";
  static String deleteVendor(String id) => "/deletevendor/$id";
  static String getVendorById(String id) => "/getvendorbyid/$id";

  /// APis endpoints for exhibition
    static const String createExhibition = "/createexhibition";
    static const String getExhibitions = "/getexhibitions";

    static String updateExhibition(String id) => "/updateexhibition/$id";
    static String deleteExhibition(String id) => "/deleteexhibition/$id";
    static String getSngleExhibition(String id) => "/getsingleexhibition/$id";

  /// Api's endpoints for labour
    static const String addLabour = "/addlabour";
    static const String getLabours = "/getlabours";
    static String updateLabour(String id) => '/updatelabour/$id';
    static String deleteLabour(String id) => "/deletelabour/$id";
    static String getSingleLabour(String id) => "getlabourbyid/$id";


  // ================= CLIENT =================
     static const String addClient = "/createClient";
     static const String getClients = "/getAllClients";
     static String clientById(String id) => "/getClientById/$id";
     static String updateClient(String id) => "/updateClient/$id";
     static String deleteClient(String id) => "/deleteClient/$id";
     static String addExhibitionToClient(String clientId, String exhibitionId,) => "/$clientId/exhibitions/$exhibitionId";
     static String clientExhibitions(String clientId) => "/$clientId/exhibitions";
     static String addStall(String clientId, String exhibitionId,) => "/$clientId/exhibitions/$exhibitionId/stalls";
     static String exhibitionClients(String exhibitionId,) => "/exhibitions/$exhibitionId/clients";
     static String clientSummary(String clientId) => "/$clientId/summary";
     static String updateStall(String clientId, String exhibitionId, String stallId,) => "/$clientId/exhibitions/$exhibitionId/stalls/$stallId";

     static String updateStallPayment(String clientId, String exhibitionId, String stallId,) => "/$clientId/exhibitions/$exhibitionId/stalls/$stallId/payment";
  // ================= LABOUR
// ================= EXHIBITION CLIENT LINK =================
//        static String linkClientToExhibition(String exhibitionId) =>
//       "/exhibition/$exhibitionId/add-client";

     static String linkClientToExhibition(
      String clientId,
      String exhibitionId,
      ) =>
      "/$clientId/exhibitions/$exhibitionId";


     // DESIGN
      static String createDesign(String clientId) =>
      "/createdesign/$clientId";

      static String getDesignById(String designId) =>
      "/getdesignbyid/$designId";

      static String clientDesigns(String clientId) =>
      "/clientdesign/$clientId";

       static String updateDesign(String designId) =>
      "/updatedesign/$designId";

         static String deleteDesign(String designId) =>
       "/deletedesign/$designId";

         static String finalDesign(String designId) =>
       "/finaldesign/$designId";

   // TRANSPORTER
     static const String createTransporter = "/createtransporter";
     static const String getTransporters = "/gettransporter";
     static String updateTransporter(String id) => "/updatetransporter/$id";

     static String deleteTransporter(String id) => "/deletetransporter/$id";
     static String getSingleTransporter(String id) =>
      "/getsingletransporter/$id";


  // ================= FINANCE VENDOR =================

  static const String createFinanceVendor = "/createFinanceVendor";

  static const String getFinanceVendorList = "/getFinanceVendorList";

  static String getFinanceVendorDetails(String vendorId) => "/getFinanceVendorDetails/$vendorId";

  static String addVendorPayment(String vendorId) => "/addVendorPayment/payment/$vendorId";


  // ================= INCOMING DOCUMENT =================

  static const String createIncomingDocument = "/createincomingdocument";

  static String getPendingItems(
      String warehouseId,
      String exhibitionId,
      ) => "/getpendingdocument/$warehouseId/$exhibitionId";

     static const searchWarehouse = "/searchwarehouse";

     static const searchExhibition = "/searchexhibition";

     static const searchLabour = "/searchlabour";

     static const searchIncoming = "/searchincomingchallan";

     static const searchOutgoing = "/searchoutgoingchallan";

     static const searchEmployee = "/searchemployee";

     static const searchItem = "/searchitem";

     static const searchClient = "/searchClient";


  static String deleteEmployee(String employeeId) => "/deleteemployee/$employeeId";

  static String productLost(String productId) => "/product/$productId/lost";

  static String productDead(String productId) => "/product/$productId/dead";

  static String productRepair(String productId) => "/product/$productId/repair";

  static String productRepaired(String productId) => "/product/$productId/repair-return";

  static String exhibitionSummary(String exhibitionId) => "/exhibition/$exhibitionId/summary";
  static String warehouseSummary(String warehouseId) => "/warehouse/$warehouseId/summary";
  static String transporterSummary(String transporterId) {
    return "/transporter/$transporterId/summary";
  }
  static String supervisorSummary(String supervisorId) {
    return "/supervisor/$supervisorId/summary";
  }

  static String vendorSummary(String vendorId) {
    return "/vendor/$vendorId/summary";
  }

  static String clientProfitSummary(String clientId) {
    return "/$clientId/summary/profit";
  }

  // ================= QUOTATION =================
  static const String createQuotation = "/createquotation";
  static const String getAllQuotations = "/getallquotations";
  static const String searchQuotation = "/searchquotation";
  static String getQuotationById(String id) => "/getquotationbyid/$id";
  static String updateQuotation(String id) => "/updatequotation/$id";
  static String deleteQuotation(String id) => "/deletequotation/$id";

  static String incomingChallanMonthlySummary({
    required int year,
    required int month,
  }) {
    return "/incoming-challan/monthly-summary?year=$year&month=$month";
  }

  // ============================================================
// OUTGOING CHALLAN MONTHLY SUMMARY
// ============================================================

  static String outgoingChallanMonthlySummary({
    required int year,
    required int month,
  }) {
    return "/outgoing-challan/monthly-summary?year=$year&month=$month";
  }

  // ============================================================
// PROJECT MONTHLY SUMMARY
// ============================================================

  static String projectMonthlySummary({
    required int year,
    required int month,
  }) {
    return "/project/summary?year=$year&month=$month";
  }
}

