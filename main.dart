import "dart:io";

void main() {
  print("Welcome to Expense Tracker System");

  List expenseinfo = [];
  while (true) {
    print("\n== Expense Tracker System Menu ==");
    print("1. Add Expense ");
    print("2. View Expense ");
    print("3. Edit Expense ");
    print("4. Delete Expense ");
    print("5. Exit");
    stdout.write("Enter Your choiceExpenseMenu : ");
    int choiceExpenseMenu = int.parse(stdin.readLineSync()!);
    if (choiceExpenseMenu == 1) {
      print("You choiceExpenseMenu : Add Expense");

      stdout.write("Expense Title : ");
      String expenseTitle = stdin.readLineSync()!;
      stdout.write("Enter Amount : ");
      num expenseAmount = num.parse(stdin.readLineSync()!);
      stdout.write("Enter Category : ");
      String expenseCategory = stdin.readLineSync()!;
      Map expense = {
        "title": expenseTitle,
        "amount": expenseAmount,
        "category": expenseCategory,
      };
      expenseinfo.add(expense);

      print("✔ Expense added successfully!");
    } else if (choiceExpenseMenu == 2) {
      if (expenseinfo.isEmpty) {
        print("No expenses found.");
      } else {
        for (var i = 0; i < expenseinfo.length; i++) {
          print("${i}) ${expenseinfo[i]}");
        }
      }
    } else if (choiceExpenseMenu == 3) {
      stdout.write("Enter the id (index)to Edit : ");
      int id = int.parse(stdin.readLineSync()!);
      stdout.write("Enter Your New Title : ");
      String newtitle = stdin.readLineSync()!;
      stdout.write("Enter Your New Amount : ");
      num newamount = num.parse(stdin.readLineSync()!);
      stdout.write("Enter Your New Category : ");
      String newcategory = stdin.readLineSync()!;
      expenseinfo[id]["title"] = newtitle;
      expenseinfo[id]["amount"] = newamount;
      expenseinfo[id]["category"] = newcategory;
      print("✔ Expense Edit successfully!");
    } else if (choiceExpenseMenu == 4) {
      stdout.write("Enter the id (index) to Delete : ");
      int id = int.parse(stdin.readLineSync()!);
      if (id < 0 || id > expenseinfo.length) {
        print("Invalid Index");
      } else {
        expenseinfo.removeAt(id);
        print("✔ Expense Delete successfully!");
      }
    } else if (choiceExpenseMenu == 5) {
      stdout.write("Are You Sure Y/N: ");
      String exit = stdin.readLineSync()!;
      if (exit == "y") {
        print("Exiting.....");
        break;
      } else if (exit == "n") {
      } else {
        print("Invalid Option");
      }
    }
  }
}
