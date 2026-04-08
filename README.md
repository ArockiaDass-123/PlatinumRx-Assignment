# PlatinumRx Assignment

This repository contains a complete reference solution for the PlatinumRx data analyst assignment.

## What is included

- `SQL/01_Hotel_Schema_Setup.sql`
  Creates the hotel management tables and inserts runnable sample data.
- `SQL/02_Hotel_Queries.sql`
  Contains solutions for all 5 hotel SQL questions.
- `SQL/03_Clinic_Schema_Setup.sql`
  Creates the clinic management tables and inserts runnable sample data.
- `SQL/04_Clinic_Queries.sql`
  Contains solutions for all 5 clinic SQL questions.
- `Spreadsheets/Ticket_Analysis.xlsx`
  Workbook with `ticket`, `feedbacks`, and `analysis` sheets plus formulas.
- `Spreadsheets/generate_ticket_analysis.py`
  Rebuilds the workbook with proper datetime cells and formulas.
- `Python/01_Time_Converter.py`
  Converts integer minutes into a human-readable format.
- `Python/02_Remove_Duplicates.py`
  Removes duplicate characters from a string using a loop.

## Assumptions

The PDF shows only representative sample rows and uses `...` for the remaining records. Because of that, the SQL inserts and spreadsheet data in this repo use a clean mock dataset that matches the schema and is large enough to answer every question meaningfully.

## SQL Notes

The SQL is written to run cleanly in SQLite because it is easy to verify locally with Python's built-in `sqlite3` module. If you want to use MySQL or PostgreSQL instead, the table design stays the same and only date functions need minor syntax changes.

## Spreadsheet Notes

The workbook demonstrates:

- Pulling `ticket_created_at` into the `feedbacks` sheet using `INDEX` + `MATCH`
- Checking whether a ticket was created and closed on the same day
- Checking whether a ticket was created and closed in the same hour of the same day
- Counting those outcomes outlet-wise with `COUNTIFS`

## How to Run

### Python

```bash
python Python/01_Time_Converter.py
python Python/02_Remove_Duplicates.py
```

### SQL verification with SQLite

You can load and run the SQL files in DB Fiddle, SQLiteOnline, VS Code SQLite extensions, or with a small local SQLite script.

### Regenerate the spreadsheet

```bash
python Spreadsheets/generate_ticket_analysis.py
```

## Submission Reminder

If you plan to submit this assignment, you still need to:

- Push this folder to a GitHub repository
- Share the spreadsheet file or upload it to Google Sheets
- Record the requested screen explanation
