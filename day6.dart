// // Synchronous - blocks the UI
// import 'dart:io';

// void syncOperation() {
//   print("Start");
//   // This blocks the entire app for 3 seconds
//   sleep(Duration(seconds: 3));
//   print("End");
// }

// // Asynchronous - doesn't block the UI
// asyncOperation() async {
//   print("Start");
//   // This runs in the background
//   await Future.delayed(Duration(seconds: 3));
//   print("End");
// }

// void main() async {
//   // print("Before sync");
//   // syncOperation(); // UI freezes here
//   // print("After sync");

//   print("Before async");
//   await asyncOperation(); // UI remains responsive
//   print("After async");
// }
