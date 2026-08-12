class UpdateStallRequest {

  final String stallNo;

  final String stallName;

  final String stallSize;

  UpdateStallRequest({

    required this.stallNo,

    required this.stallName,

    required this.stallSize,
  });

  Map<String,dynamic> toJson(){

    return{

      "stall_no":stallNo,

      "stall_name":stallName,

      "stall_size":stallSize,

    };
  }
}