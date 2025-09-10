import 'package:shared_preferences/shared_preferences.dart';

class Translation {
  static String? currentLanguage;

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Login page
      'welcome': 'Welcome To Al Mazaya',
      'employeeSelfService': 'Employee Self Service',
      'useCredentials': 'Use Your Credentials to Login',
      'employeeId': 'Employee Id (Required)',
      'password': 'Password (Required)',
      'loginFailed': 'Login Failed. Please check your credentials.',
      'login': 'Login',
      'loginWithOtp': 'Login With OTP',

      //OTP page
      'otpCode': 'OTP Code',
      'otpSentSuccess': 'OTP has been sent to your email',
      'verifyOtp': 'Verify OTP',
      'enterOtp': "Please enter the OTP sent to your email",
      'otp': "Enter OTP",
      'backToLogin': "Back to Login",

      // Home page
      'Title': 'Al Mazaya ESS',
      'Leaves': 'Leaves',
      'HR Requests': 'HR Requests',
      'Benefits': 'My Benefits',
      'Payslip': 'Payslip',
      'Settings': 'Settings',

      //Leaves page
      'ApplyLeave': 'Apply Leave',
      'ViewLeave': 'View My Leaves',
      'LeaveBalance': 'Leave Balances',

      'applyLeave': 'Apply Leave',
      'leaveType': 'Leave Type',
      'remaining': 'Remaining',
      'startDate': 'Start Date',
      'endDate': 'End Date',
      'notes': 'Notes',
      'saveDraft': 'Save Draft',
      'submitForApproval': 'Submit For Approval',
      'leaveBalances': 'Leave Balances',
      'myLeaves': 'My Leaves',
      'fillRequiredFields': 'Please fill all required fields',

      // Leave Balances Screen
      'remainingDays': 'Remaining: ',

      // My Leaves Screen
      'leaveHistory': 'Leave History',
      'leave': 'Leave',
      'type': 'Type',
      'status': 'Status',
      'approved': 'Approved',
      'backToApplyLeave': 'Back to Apply Leave',
      'sickLeave': 'Sick Leave',

      // LeaveBalanceCard
      'annualLeave': 'Annual Leave 25 Days',
      'casualLeave': 'Casual Leave 3 Days',
      'condolenceForeign': 'Condolence Foreign 5 Days',
      'condolenceLocal': 'Condolence Local 3 Days',
      'hajjLeave': 'Hajj Leave',
      'sickLeaveHalf': 'Sick Leave Half 10 Days',
      'unpaidLeave': 'Unpaid Leave',

      //MyBenefits
      'myBenefits' : 'My Benefits',

      //PaySlip
      'selectYearMonth': 'Select Year and Month',
      'year': 'Year',
      'month': 'Month',
      'selectMonth': 'Select Month',
      'ok': 'OK',
      'cancel': 'Cancel',
      'nothingFound': 'Nothing Found',
      'pleaseSelectYearMonth': 'Please select both year and month.',
      'total': 'Total',
      'payslip': 'Payslip',

      // HR NewRequest page
      'newHrRequest': 'New HR Request',
      'viewRequest': 'View My Request',
      'createNewRequest': 'Create a New Request',
      'selectPriority': 'Select a priority',
      'selectRequestType': 'Select Request Type',
      'employmentLetter': 'Employment Letter',
      'employmentVerification': 'Employment Verification Letter',
      'bankLetter': 'Standard Bank Letter',
      'priority': 'Priority',
      'high': 'High',
      'medium': 'Medium',
      'low': 'Low',
      'description': 'Description',
      'enterDescription': 'Enter a brief description',
      'selectDate': 'Select Date',
      'chooseDate': 'Choose a date',
      'submitRequest': 'Submit Request',
      'pleaseSelectType': 'Please select a request type.',
      'pleaseSelectPriority': 'Please select a priority.',
      'pleaseEnterDescription': 'Please provide a description.',
      'pleaseSelectDate': 'Please select a date.',
      'requestSubmitted': 'Request submitted successfully!',
      'unknownError': 'Unknown Error',
      'close': 'Close',

      'hrRequests': 'HR Requests',
      'searchByType': 'Search by type',
      'noRequestsFound': 'No requests found.',
      'loading': 'Loading...',
      'requestDetails': 'Request Details',
      'id': 'ID',
      'type1': 'Type',
      'dueDate': 'Due Date',
      'status1': 'Status',
      'backToRequests': 'Back to Requests',

    },
    'ar': {
      // Login page
      'welcome': 'مرحبا بكم في المزايا',
      'employeeSelfService': 'خدمة ذاتية للموظفين',
      'useCredentials': 'استخدم بيانات الاعتماد الخاصة بك لتسجيل الدخول',
      'employeeId': 'معرف الموظف (مطلوب)',
      'password': 'كلمة المرور (مطلوبة)',
      'loginFailed': 'فشل تسجيل الدخول. يرجى التحقق من بيانات الاعتماد الخاصة بك.',
      'login': 'تسجيل الدخول',
      'loginWithOtp': 'تسجيل الدخول باستخدام OTP',

      // OTP page
      'otpCode': 'رمز التحقق',
      'otpSentSuccess': 'تم إرسال رمز التحقق إلى بريدك الإلكتروني',
      'verifyOtp': 'تحقق من الرمز',
      'enterOtp': "الرجاء إدخال رمز التحقق المرسل إلى بريدك الإلكتروني",
      'otp': "أدخل رمز التحقق",
      'backToLogin': "العودة إلى تسجيل الدخول",


      // Home page
      'Title': 'لجنة مكافحة المنشطات القطرية - الخدمة الذاتية',
      'Leaves': 'إجازة',
      'HR Requests': 'الطلبات',
      'Benefits': 'فوائدي',
      'Payslip': 'شهادة الراتب',
      'Settings': 'إعدادات',

      //Leave page
      'ApplyLeave': 'تقديم إجازة',
      'ViewLeave': 'عرض إجازاتي',
      'LeaveBalance': 'رصيد الإجازات',

      'applyLeave': 'تقديم إجازة',
      'leaveType': 'نوع الإجازة',
      'remaining': 'المتبقي',
      'startDate': 'تاريخ البداية',
      'endDate': 'تاريخ النهاية',
      'notes': 'ملاحظات',
      'saveDraft': 'حفظ كمسودة',
      'submitForApproval': 'إرسال للموافقة',
      'leaveBalances': 'أرصدة الإجازات',
      'myLeaves': 'إجازاتي',
      'fillAllFields': 'يرجى ملء جميع الحقول المطلوبة',
      'fillRequiredFields': 'يرجى ملء كافة الحقول المطلوبة',
      'remainingDays': 'التذكير:',

      // Leave types
      'annualLeave': 'إجازة سنوية 25 يوم',
      'carryForwardLeaves': 'إجازات مرحلة',
      'casualLeave': 'إجازة عارضة 3 أيام',
      'condolenceForeign': 'إجازة عزاء خارجي 5 أيام',
      'condolenceLocal': 'إجازة عزاء محلي 3 أيام',
      'hajjLeave': 'إجازة الحج',
      'marriageLeave': 'إجازة زواج',
      'maternityLeave': 'إجازة أمومة 50 يوم',
      'sickLeave': 'إجازة مرضية',
      'sickLeaveHalf': 'إجازة مرضية نصف يوم 10 أيام',
      'unpaidLeave': 'إجازة بدون راتب',

      'leaveHistory': 'تاريخ الإجازات',
      'backToApplyLeave': 'العودة لتقديم الإجازة',

      // Leave History Card
      'leave': 'إجازة',
      'type': 'نوع',
      'status': 'حالة',
      'approved': 'موافقة',


      //MyBenefits
      'myBenefits' : 'فوائدي',

      //PaySlip
      'selectYearMonth': 'اختر السنة والشهر',
      'year': 'السنة',
      'month': 'الشهر',
      'selectMonth': 'اختر الشهر',
      'ok': 'موافق',
      'cancel': 'إلغاء',
      'nothingFound': 'لم يتم العثور على شيء',
      'pleaseSelectYearMonth': 'يرجى اختيار السنة والشهر معًا.',
      'payslip': 'كشف الراتب',

      // HR NewRequest page
      'newHrRequest': 'طلب موارد بشرية جديد',
      'viewRequest' : 'عرض طلبي',
      'createNewRequest': 'إنشاء طلب جديد',

      'selectRequestType': 'اختر نوع الطلب',
      'employmentLetter': 'خطاب توظيف',
      'employmentVerification': 'خطاب تحقق من التوظيف',
      'selectPriority': 'حدد الأولوية',
      'bankLetter': 'خطاب بنك قياسي',
      'priority': 'الأولوية',
      'high': 'عالية',
      'medium': 'متوسطة',
      'low': 'منخفضة',
      'description': 'الوصف',
      'enterDescription': 'أدخل وصفاً موجزاً',
      'selectDate': 'اختر التاريخ',
      'chooseDate': 'اختر تاريخاً',
      'submitRequest': 'تقديم الطلب',
      'pleaseSelectType': 'يرجى اختيار نوع الطلب.',
      'pleaseSelectPriority': 'يرجى اختيار الأولوية.',
      'pleaseEnterDescription': 'يرجى تقديم وصف.',
      'pleaseSelectDate': 'يرجى اختيار تاريخ.',
      'requestSubmitted': 'تم تقديم الطلب بنجاح!',
      'unknownError': 'خطأ غير معروف',
      'close': 'إغلاق',

      'hrRequests': 'طلبات الموارد البشرية',
      'searchByType': 'ابحث حسب النوع',
      'noRequestsFound': 'لا توجد طلبات.',
      'loading': 'جاري التحميل...',
      'requestDetails': 'تفاصيل الطلب',
      'id': 'رقم الهوية',
      'type1': 'النوع',
      'dueDate': 'تاريخ الاستحقاق',
      'status1': 'الحالة',
      'backToRequests': 'الرجوع إلى الطلبات',
    },
  };

  static String getText(String key) {
    return _localizedValues[currentLanguage]?[key] ?? 'Translation not found';
  }

  static List<String> getMonths() {
    if (currentLanguage == 'en') {
      return [
        'January', 'February', 'March', 'April', 'May', 'June',
        'July', 'August', 'September', 'October', 'November', 'December',
      ];
    } else {
      return [
        'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
        'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
      ];
    }
  }

  static Future<void> init() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    currentLanguage = prefs.getString('language') ?? 'en';
  }

  static Future<void> changeLanguage(String language) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', language);
    currentLanguage = language;
  }
}