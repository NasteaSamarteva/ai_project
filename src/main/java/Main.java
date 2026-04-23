import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.HashSet;
import java.util.Random;
import java.util.Scanner;
import java.util.Set;

public class Main {
    private static final String EXCEL_FILE = "students.xlsx";
    private static final String SHEET_NAME = "Students";

    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        Random random = new Random();
        Set<String> existingStudents = new HashSet<>();

        try {
            loadExistingStudents(existingStudents);
        } catch (IOException e) {
            System.out.println("Warning: Could not load existing students from Excel: " + e.getMessage());
        }

        System.out.println("=== Exam Ticket System ===");
        System.out.println("This program stores student names and ticket numbers in students.xlsx.");

        while (true) {
            System.out.print("Enter first name: ");
            String firstName = normalizeName(scanner.nextLine());

            System.out.print("Enter last name: ");
            String lastName = normalizeName(scanner.nextLine());

            if (firstName.isEmpty() || lastName.isEmpty()) {
                System.out.println("Both first name and last name are required. Please try again.");
                continue;
            }

            String studentKey = firstName + "|" + lastName;
            if (existingStudents.contains(studentKey)) {
                System.out.println("Student already exists. Try again.");
                continue;
            }

            existingStudents.add(studentKey);

            int ticketNumber = random.nextInt(20) + 1;
            System.out.println("Generated ticket number: " + ticketNumber);

            try {
                saveStudentToExcel(firstName, lastName, ticketNumber);
                System.out.println("Saved student to " + EXCEL_FILE + ".");
            } catch (IOException e) {
                System.out.println("Error saving to Excel file: " + e.getMessage());
                break;
            }

            System.out.println("Press ENTER to add another student, or type ESC then ENTER to exit.");
            String command = scanner.nextLine().trim();
            if (command.equalsIgnoreCase("ESC")) {
                System.out.println("Exiting. Goodbye!");
                break;
            }
        }

        scanner.close();
    }

    private static void saveStudentToExcel(String firstName, String lastName, int ticketNumber) throws IOException {
        Path path = Paths.get(EXCEL_FILE);
        Workbook workbook;
        Sheet sheet;

        if (Files.exists(path)) {
            try (InputStream inputStream = Files.newInputStream(path)) {
                workbook = new XSSFWorkbook(inputStream);
            }
        } else {
            workbook = new XSSFWorkbook();
        }

        sheet = workbook.getSheet(SHEET_NAME);
        if (sheet == null) {
            sheet = workbook.createSheet(SHEET_NAME);
        }

        if (sheet.getPhysicalNumberOfRows() == 0 || sheet.getRow(0) == null || sheet.getRow(0).getCell(0) == null) {
            createHeaderRow(sheet);
        }

        int nextRowNum = sheet.getLastRowNum() + 1;
        Row row = sheet.createRow(nextRowNum);
        row.createCell(0).setCellValue(firstName);
        row.createCell(1).setCellValue(lastName);
        row.createCell(2).setCellValue(ticketNumber);

        try (OutputStream outputStream = Files.newOutputStream(path)) {
            workbook.write(outputStream);
        }

        workbook.close();
    }

    private static void createHeaderRow(Sheet sheet) {
        Row header = sheet.createRow(0);
        header.createCell(0).setCellValue("First Name");
        header.createCell(1).setCellValue("Last Name");
        header.createCell(2).setCellValue("Ticket Number");
    }

    private static void loadExistingStudents(Set<String> existingStudents) throws IOException {
        Path path = Paths.get(EXCEL_FILE);
        if (!Files.exists(path)) {
            return; // No file yet, set remains empty
        }

        try (InputStream inputStream = Files.newInputStream(path)) {
            Workbook workbook = new XSSFWorkbook(inputStream);
            Sheet sheet = workbook.getSheet(SHEET_NAME);
            if (sheet == null) {
                workbook.close();
                return;
            }

            for (int i = 1; i <= sheet.getLastRowNum(); i++) { // Start from 1 to skip header
                Row row = sheet.getRow(i);
                if (row != null) {
                    String firstName = normalizeName(row.getCell(0).getStringCellValue());
                    String lastName = normalizeName(row.getCell(1).getStringCellValue());
                    String studentKey = firstName + "|" + lastName;
                    existingStudents.add(studentKey);
                }
            }

            workbook.close();
        }
    }

    private static String normalizeName(String name) {
        if (name == null || name.trim().isEmpty()) {
            return "";
        }
        name = name.trim().toLowerCase();
        return name.substring(0, 1).toUpperCase() + name.substring(1);
    }
}
