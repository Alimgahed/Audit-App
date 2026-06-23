import os
from fpdf import FPDF
from openpyxl import Workbook

output_dir = '/Users/alimegahed/audit_flow/assets/demo_documents/'
os.makedirs(output_dir, exist_ok=True)

pdf_files = [
    ('commercial_registration_01.pdf', 'Commercial Registration (CR) - Client A\\nValid until 2026.'),
    ('commercial_registration_02.pdf', 'Commercial Registration (CR) - Client B\\nValid until 2027.'),
    ('tax_card_01.pdf', 'Tax Card - Client A\\nTax ID: 123-456-789.'),
    ('tax_card_02.pdf', 'Tax Card - Client B\\nTax ID: 987-654-321.'),
    ('vat_certificate_01.pdf', 'VAT Certificate - Client A\\nVAT ID: VAT-12345.'),
    ('vat_certificate_02.pdf', 'VAT Certificate - Client B\\nVAT ID: VAT-98765.'),
    ('trade_license_01.pdf', 'Trade License for Main Branch.\\nIssued by Chamber of Commerce.'),
    ('bank_letter_01.pdf', 'Bank Confirmation Letter.\\nBalance: EGP 5,000,000.'),
    ('engagement_letter_01.pdf', 'Audit Engagement Letter 2024.\\nSigned by Partner.'),
    ('audit_report_2024.pdf', "Independent Auditor's Report 2024.\\nUnqualified Opinion."),
    ('audit_report_2025.pdf', "Independent Auditor's Report 2025.\\nDraft Version."),
    ('financial_statements_2024.pdf', 'Financial Statements for the year ended Dec 31, 2024.\\nIncludes Balance Sheet, Income Statement.'),
    ('financial_statements_2025.pdf', 'Financial Statements for the year ended Dec 31, 2025.\\nManagement Accounts.'),
]

for filename, text in pdf_files:
    pdf = FPDF()
    pdf.add_page()
    pdf.set_font("Arial", size=15)
    pdf.cell(200, 10, txt="Audit Flow - Dummy Document", ln=True, align='C')
    pdf.set_font("Arial", size=12)
    for line in text.split('\\n'):
        pdf.cell(200, 10, txt=line, ln=True, align='L')
    pdf.output(os.path.join(output_dir, filename))

excel_files = [
    ('trial_balance.xlsx', ['Account Code', 'Account Name', 'Debit', 'Credit'], [
        ['1001', 'Cash in Bank', 5000000, 0],
        ['2001', 'Accounts Payable', 0, 1500000],
        ['3001', 'Capital', 0, 3500000]
    ]),
    ('general_ledger.xlsx', ['Date', 'Description', 'Debit', 'Credit', 'Balance'], [
        ['2024-01-01', 'Opening Balance', 5000000, 0, 5000000],
        ['2024-01-15', 'Payment to Vendor', 0, 500000, 4500000]
    ]),
]

for filename, headers, rows in excel_files:
    wb = Workbook()
    ws = wb.active
    ws.append(headers)
    for row in rows:
        ws.append(row)
    wb.save(os.path.join(output_dir, filename))

print("Successfully generated all dummy documents.")
