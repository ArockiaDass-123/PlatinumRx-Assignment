from datetime import datetime
from pathlib import Path

from openpyxl import Workbook
from openpyxl.styles import Font
from openpyxl.utils import get_column_letter


OUTPUT_PATH = Path(__file__).with_name("Ticket_Analysis.xlsx")
DATETIME_FORMAT = "yyyy-mm-dd hh:mm:ss"


def auto_fit_columns(worksheet) -> None:
    for column_cells in worksheet.columns:
        max_length = max(len(str(cell.value)) if cell.value is not None else 0 for cell in column_cells)
        worksheet.column_dimensions[get_column_letter(column_cells[0].column)].width = max_length + 4


def build_workbook() -> Workbook:
    wb = Workbook()
    ws_ticket = wb.active
    ws_ticket.title = "ticket"
    ws_feedbacks = wb.create_sheet("feedbacks")
    ws_analysis = wb.create_sheet("analysis")

    ticket_headers = [
        "ticket_id",
        "created_at",
        "closed_at",
        "outlet_id",
        "cms_id",
        "same_day",
        "same_hour_same_day",
    ]
    feedback_headers = ["cms_id", "feedback_at", "feedback_rating", "ticket_created_at"]
    analysis_headers = ["outlet_id", "same_day_ticket_count", "same_hour_same_day_ticket_count"]

    ticket_rows = [
        ["isu-sjd-457", datetime(2021, 8, 19, 16, 45, 43), datetime(2021, 8, 22, 12, 33, 32), "wrqy-juv-978", "vew-iuvd-12"],
        ["qer-fal-092", datetime(2021, 8, 21, 11, 9, 22), datetime(2021, 8, 21, 17, 13, 45), "8woh-k3u-23b", "cms-1002"],
        ["tik-1003", datetime(2021, 8, 21, 9, 15, 10), datetime(2021, 8, 21, 9, 45, 1), "wrqy-juv-978", "cms-1003"],
        ["tik-1004", datetime(2021, 8, 22, 14, 2, 0), datetime(2021, 8, 23, 10, 5, 0), "8woh-k3u-23b", "cms-1004"],
        ["tik-1005", datetime(2021, 8, 22, 10, 0, 0), datetime(2021, 8, 22, 10, 40, 0), "nmbq-pld-882", "cms-1005"],
        ["tik-1006", datetime(2021, 8, 23, 18, 20, 0), datetime(2021, 8, 23, 20, 10, 0), "nmbq-pld-882", "cms-1006"],
        ["tik-1007", datetime(2021, 8, 24, 8, 55, 0), datetime(2021, 8, 24, 8, 59, 0), "wrqy-juv-978", "cms-1007"],
        ["tik-1008", datetime(2021, 8, 24, 13, 5, 0), datetime(2021, 8, 25, 13, 30, 0), "8woh-k3u-23b", "cms-1008"],
    ]
    feedback_rows = [
        ["vew-iuvd-12", datetime(2021, 8, 21, 13, 26, 48), 3],
        ["cms-1002", datetime(2021, 8, 21, 18, 0, 0), 4],
        ["cms-1003", datetime(2021, 8, 21, 11, 0, 0), 5],
        ["cms-1005", datetime(2021, 8, 22, 12, 30, 0), 4],
        ["cms-1007", datetime(2021, 8, 24, 9, 10, 0), 5],
        ["cms-1008", datetime(2021, 8, 25, 15, 45, 0), 2],
    ]
    outlets = ["8woh-k3u-23b", "nmbq-pld-882", "wrqy-juv-978"]

    for col, value in enumerate(ticket_headers, start=1):
        ws_ticket.cell(row=1, column=col, value=value)
    for row_index, row in enumerate(ticket_rows, start=2):
        for col, value in enumerate(row, start=1):
            cell = ws_ticket.cell(row=row_index, column=col, value=value)
            if col in (2, 3):
                cell.number_format = DATETIME_FORMAT
        ws_ticket.cell(row=row_index, column=6, value=f'=INT(B{row_index})=INT(C{row_index})')
        ws_ticket.cell(
            row=row_index,
            column=7,
            value=f'=AND(INT(B{row_index})=INT(C{row_index}),HOUR(B{row_index})=HOUR(C{row_index}))',
        )

    for col, value in enumerate(feedback_headers, start=1):
        ws_feedbacks.cell(row=1, column=col, value=value)
    for row_index, row in enumerate(feedback_rows, start=2):
        for col, value in enumerate(row, start=1):
            cell = ws_feedbacks.cell(row=row_index, column=col, value=value)
            if col == 2:
                cell.number_format = DATETIME_FORMAT
        ws_feedbacks.cell(row=row_index, column=4, value=f'=INDEX(ticket!B:B,MATCH(A{row_index},ticket!E:E,0))')
        ws_feedbacks.cell(row=row_index, column=4).number_format = DATETIME_FORMAT

    for col, value in enumerate(analysis_headers, start=1):
        ws_analysis.cell(row=1, column=col, value=value)
    for row_index, outlet in enumerate(outlets, start=2):
        ws_analysis.cell(row=row_index, column=1, value=outlet)
        ws_analysis.cell(row=row_index, column=2, value=f'=COUNTIFS(ticket!D:D,A{row_index},ticket!F:F,TRUE)')
        ws_analysis.cell(row=row_index, column=3, value=f'=COUNTIFS(ticket!D:D,A{row_index},ticket!G:G,TRUE)')

    for worksheet in [ws_ticket, ws_feedbacks, ws_analysis]:
        for cell in worksheet[1]:
            cell.font = Font(bold=True)
        auto_fit_columns(worksheet)

    return wb


if __name__ == "__main__":
    workbook = build_workbook()
    workbook.save(OUTPUT_PATH)
    print(OUTPUT_PATH)
