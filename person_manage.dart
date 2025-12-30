import 'person.dart';
import 'student.dart';
import 'teacher.dart';
import 'dart:io';

List<Person> people = [];

void main() {
  while (true) {
    print("1. Nhập dữ liệu");
    print("2. Cập nhật thông tin Student");
    print("3. Hiển thị Teacher có lương > 1000");
    print("4. Báo cáo Student đạt ĐTB >= 6");
    print("5. Thoát");
    stdout.write("Mời chọn chức năng: ");

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        inputData();
        break;
      case '2':
        updateStudent();
        break;
      case '3':
        displayHighSalaryTeachers();
        break;
      case '4':
        reportPassedStudents();
        break;
      case '5':
        exit(0);
      default: // khác
        print("Chỉ chọn 1 đến 5.");
        break;
    }
  }
}

//check mail
bool isValidEmail(String email) {
  final emailRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  return emailRegExp.hasMatch(email);
}

//check diem
bool isValidScore(double score) {
  return score >= 0 && score <= 10;
}


// check ngay sinh
bool isValidBirthDate(String date) {
  final dateRegExp = RegExp(r"^\d{2}/\d{2}/\d{4}$");
  if (!dateRegExp.hasMatch(date)) return false;

  try {
    var parts = date.split('/');
    int day = int.parse(parts[0]);
    int month = int.parse(parts[1]);
    int year = int.parse(parts[2]);

    if (month < 1 || month > 12) return false;
    if (day < 1 || day > 31) return false;
    // Có thể thêm kiểm tra năm nhuận nếu cần chi tiết hơn
    return true;
  } catch (e) {
    return false;
  }
}


// nhap va check du lieu
String inputWithValidation(String prompt, bool Function(String) validator, String errorMsg) {
  while (true) {
    stdout.write(prompt);
    String input = stdin.readLineSync() ?? "";
    if (validator(input)) return input;
    print(errorMsg);
  }
}



void inputData() {
  stdout.write("Bạn muốn nhập (1) Student hay (2) Teacher? ");
  String? type = stdin.readLineSync();

  stdout.write("Họ tên: ");
  String name = stdin.readLineSync()!;
  stdout.write("Giới tính: ");
  String gender = stdin.readLineSync()!;
  stdout.write("Số điện thoại: ");
  String phone = stdin.readLineSync()!;
  //stdout.write("Email: ");
  //String email = stdin.readLineSync()!;
  String email = inputWithValidation("Email: ", isValidEmail, "Sai định dạng email!");

  // Thay thế if-else bằng switch dựa trên biến 'type'
  switch (type) {
    case '1': // Student
      stdout.write("Mã Student: ");
      String id = stdin.readLineSync()!;
      //stdout.write("Điểm lý thuyết (0-10): ");
      //double t = double.parse(stdin.readLineSync()!);
      //stdout.write("Điểm thực hành (0-10): ");
      //double p = double.parse(stdin.readLineSync()!);

      double t = double.parse(inputWithValidation("Điểm lý thuyết: ", (s) => isValidScore(double.tryParse(s) ?? -1), "Điểm từ 0-10!"));
      double p = double.parse(inputWithValidation("Điểm thực hành: ", (s) => isValidScore(double.tryParse(s) ?? -1), "Điểm từ 0-10!"));


      people.add(Student(name, gender, phone, email, id, t, p));
      print("Đã thêm Student thành công!");
      break;

    case '2': // Teacher
      stdout.write("Lương cơ bản: ");
      double bs = double.parse(stdin.readLineSync()!);
      stdout.write("Phụ cấp: ");
      double sub = double.parse(stdin.readLineSync()!);

      people.add(Teacher(name, gender, phone, email, bs, sub));
      print("Đã thêm Teacher thành công!");
      break;

    default: // khác
      print("Chỉ chọn 1 hoặc 2.");
      break;
  }
}


void updateStudent() {

  stdout.write("Nhập mã Student cần cập nhật: ");
  String id = stdin.readLineSync()!;
  bool found = false;

  for (var p in people) {
    if (p is Student && p.studentId == id) {
      stdout.write("Cập nhật tên mới: ");
      p.fullName = stdin.readLineSync()!;
      stdout.write("Cập nhật điểm lý thuyết: ");
      p.theory = double.parse(stdin.readLineSync()!);
      stdout.write("Cập nhật điểm thực hành: ");
      p.practice = double.parse(stdin.readLineSync()!);
      print(" Đã cập nhật thành công!");
      found = true;
      break;
    }
  }
  if (!found) print("Không tìm thấy Student có mã này.");

}

void displayHighSalaryTeachers() {

  var teachers = people.whereType<Teacher>().where((t) => t.calculateSalary() > 1000);

  if (teachers.isEmpty) print("Không có Teacher nào có lương > 1000.");
  else teachers.forEach(print);
}


void reportPassedStudents() {

  var passed = people.whereType<Student>().where((s) => s.calculateFinalMark() >= 6);

  if (passed.isEmpty) print("Không có học sinh nào đạt ĐTB >= 6.");
  else passed.forEach(print);
}

