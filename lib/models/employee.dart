class Employee {
  final String empId;
  final String language;
  final DateTime registeredOn;
  final bool isUserShouldChangePassword;
  final bool isActive;
  final DateTime probationDate;
  final DateTime birthDate;
  final String bankName;
  final String bankAccount;
  final String staffType;
  final String imageNewExt;
  final String imageNew;
  final String grade;
  final String countryRegionId;
  final String nationality;
  final String dataAreaName;
  final String hrDataAreaName;
  final String finDataAreaName;
  final String deptId;
  final String email;
  final int employmentTypeId;
  final String jobId;
  final String name;
  final String arabicName;
  final String shortName;
  final String orgName;
  final String titleId;
  final String arabicTitleId;
  final String networkAlias;
  final String reportingTo;
  final DateTime validFrom;
  final DateTime validTo;
  final String worker;
  final String proPicUrl;

  Employee({
    required this.empId,
    required this.language,
    required this.registeredOn,
    required this.isUserShouldChangePassword,
    required this.isActive,
    required this.probationDate,
    required this.birthDate,
    required this.bankName,
    required this.bankAccount,
    required this.staffType,
    required this.imageNewExt,
    required this.imageNew,
    required this.grade,
    required this.countryRegionId,
    required this.nationality,
    required this.dataAreaName,
    required this.hrDataAreaName,
    required this.finDataAreaName,
    required this.deptId,
    required this.email,
    required this.employmentTypeId,
    required this.jobId,
    required this.name,
    required this.arabicName,
    required this.shortName,
    required this.orgName,
    required this.titleId,
    required this.arabicTitleId,
    required this.networkAlias,
    required this.reportingTo,
    required this.validFrom,
    required this.validTo,
    required this.worker,
    required this.proPicUrl,
  });

  // Factory method to create an instance from a JSON map
  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      empId: json['empId'],
      language: json['language'],
      registeredOn: DateTime.parse(json['registeredOn']),
      isUserShouldChangePassword: json['isUserShouldChangePassword'],
      isActive: json['isActive'],
      probationDate: DateTime.parse(json['probationDate']),
      birthDate: DateTime.parse(json['birthDate']),
      bankName: json['bankName'],
      bankAccount: json['bankAccount'],
      staffType: json['staffType'],
      imageNewExt: json['imageNewExt'],
      imageNew: json['imageNew'],
      grade: json['grade'],
      countryRegionId: json['countryRegionId'],
      nationality: json['nationality'],
      dataAreaName: json['dataAreaName'],
      hrDataAreaName: json['hrDataAreaName'],
      finDataAreaName: json['finDataAreaName'],
      deptId: json['deptId'],
      email: json['email'],
      employmentTypeId: json['employmentTypeId'],
      jobId: json['jobId'],
      name: json['name'],
      arabicName: json['arabicName'],
      shortName: json['shortName'],
      orgName: json['orgName'],
      titleId: json['titleId'],
      arabicTitleId: json['arabicTitleId'],
      networkAlias: json['networkAlias'],
      reportingTo: json['reportingTo'],
      validFrom: DateTime.parse(json['validFrom']),
      validTo: DateTime.parse(json['validTo']),
      worker: json['worker'],
      proPicUrl: json['proPicUrl'],
    );
  }
}
