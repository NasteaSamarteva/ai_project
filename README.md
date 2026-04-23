<<<<<<< HEAD
# Exam Ticket System

A simple Java console application that saves student first name, last name, and a random exam ticket number to an Excel file (`students.xlsx`).

## Project Structure

- `pom.xml` - Maven project file with Apache POI dependency
- `src/main/java/Main.java` - Main Java application
- `students.xlsx` - Excel file created automatically when the program runs

## Requirements

- Java JDK 17 or newer
- Maven

> If Maven is not installed, install it first or use your package manager to add `maven`.

## Build Instructions

1. Open a terminal in the project folder:
   ```sh
   cd C:\Users\Asus\ExamTicketSystem
   ```
2. Build the project with Maven:
   ```sh
   mvn clean package
   ```

## Run Instructions

After building successfully, run the program with:

```sh
java -jar target\exam-ticket-system-1.0.0-jar-with-dependencies.jar
```

## How it works

1. The program asks for first name and last name.
2. It generates a random ticket number from 1 to 20.
3. It writes the data to `students.xlsx`.
4. It appends data if the file already exists.
5. After each student, press ENTER to continue or type `ESC` and press ENTER to exit.

## Notes

- The Excel file is created automatically if it does not exist.
- Existing student records are preserved and new entries are appended.
=======
# ai_project
>>>>>>> 0ce8ee0c17b4256a869caf36cf4fe6021e3a2536
