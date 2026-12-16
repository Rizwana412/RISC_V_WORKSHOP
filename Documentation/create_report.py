import os
from reportlab.lib import colors
from reportlab.lib.enums import TA_CENTER, TA_LEFT
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.units import mm
from reportlab.lib.utils import ImageReader
from reportlab.platypus import (
    SimpleDocTemplate, Paragraph, Spacer, Image,
    PageBreak, Table, TableStyle, KeepTogether
)

ROOT = os.path.expanduser("~/RISC_V_WORKSHOP")
OUTPUT = os.path.join(ROOT, "Documentation", "RISC_V_Workshop_Report.pdf")

doc = SimpleDocTemplate(
    OUTPUT,
    pagesize=A4,
    rightMargin=18*mm,
    leftMargin=18*mm,
    topMargin=19*mm,
    bottomMargin=18*mm
)

styles = getSampleStyleSheet()
styles.add(ParagraphStyle(
    name="CoverTitle", parent=styles["Title"],
    fontName="Helvetica-Bold", fontSize=25,
    leading=32, alignment=TA_CENTER,
    textColor=colors.HexColor("#17365D"), spaceAfter=12
))
styles.add(ParagraphStyle(
    name="CoverSub", parent=styles["Normal"],
    fontSize=14, leading=21, alignment=TA_CENTER,
    textColor=colors.HexColor("#45627F")
))
styles.add(ParagraphStyle(
    name="SectionTitle", parent=styles["Heading1"],
    fontSize=19, leading=24, textColor=colors.HexColor("#17365D"),
    spaceBefore=8, spaceAfter=12
))
styles.add(ParagraphStyle(
    name="PracticalTitle", parent=styles["Heading2"],
    fontSize=14, leading=19, textColor=colors.HexColor("#24527A"),
    spaceBefore=5, spaceAfter=9
))
styles.add(ParagraphStyle(
    name="BodyCustom", parent=styles["BodyText"],
    fontSize=9.5, leading=14, alignment=TA_LEFT,
    spaceAfter=8
))
styles.add(ParagraphStyle(
    name="SmallCustom", parent=styles["BodyText"],
    fontSize=8, leading=11, textColor=colors.HexColor("#555555")
))
styles.add(ParagraphStyle(
    name="CenterCustom", parent=styles["BodyText"],
    fontSize=11, leading=17, alignment=TA_CENTER
))

story = []

def footer(canvas, document):
    canvas.saveState()
    if document.page > 1:
        canvas.setStrokeColor(colors.HexColor("#D5DEE8"))
        canvas.line(18*mm, 14*mm, 192*mm, 14*mm)
        canvas.setFont("Helvetica", 8)
        canvas.setFillColor(colors.HexColor("#607080"))
        canvas.drawString(18*mm, 9*mm, "VSDIAT RISC-V Workshop | Rizwana")
        canvas.drawRightString(192*mm, 9*mm, "Page %d" % document.page)
    canvas.restoreState()

def add_image(path):
    if not os.path.isfile(path):
        return Paragraph(
            "<b>Screenshot missing:</b> " + os.path.basename(path),
            styles["SmallCustom"]
        )
    reader = ImageReader(path)
    iw, ih = reader.getSize()
    max_w, max_h = 174*mm, 112*mm
    scale = min(max_w / iw, max_h / ih)
    return Image(path, width=iw*scale, height=ih*scale)

def add_practical(day, number, title, objective, details, result, screenshot):
    story.append(Paragraph(
        "Day %s | Practical %s" % (day, number),
        styles["PracticalTitle"]
    ))
    story.append(Paragraph(title, styles["SectionTitle"]))
    story.append(Paragraph("<b>Objective:</b> " + objective, styles["BodyCustom"]))
    story.append(Paragraph("<b>Implementation:</b> " + details, styles["BodyCustom"]))
    story.append(Paragraph("<b>Result:</b> " + result, styles["BodyCustom"]))
    story.append(Spacer(1, 5))
    story.append(Paragraph("<b>Practical screenshot</b>", styles["BodyCustom"]))
    story.append(add_image(os.path.join(ROOT, "Day_%s" % day, "screenshots", screenshot)))
    story.append(PageBreak())

# COVER PAGE
story.append(Spacer(1, 32*mm))
story.append(Paragraph("VSDIAT", styles["CoverSub"]))
story.append(Spacer(1, 8*mm))
story.append(Paragraph("RISC-V WORKSHOP", styles["CoverTitle"]))
story.append(Paragraph("Practical Workshop Report", styles["CoverSub"]))
story.append(Spacer(1, 20*mm))

cover_data = [
    ["Student Name", "Rizwana"],
    ["College", "Anurag University"],
    ["Department", "Electronics and Communication Engineering"],
    ["Workshop", "VSDIAT RISC-V Workshop"],
    ["Duration", "Two Days"],
]
cover_table = Table(cover_data, colWidths=[48*mm, 105*mm], rowHeights=14*mm)
cover_table.setStyle(TableStyle([
    ("BACKGROUND", (0,0), (0,-1), colors.HexColor("#EAF0F7")),
    ("TEXTCOLOR", (0,0), (0,-1), colors.HexColor("#17365D")),
    ("FONTNAME", (0,0), (0,-1), "Helvetica-Bold"),
    ("FONTNAME", (1,0), (1,-1), "Helvetica"),
    ("FONTSIZE", (0,0), (-1,-1), 9),
    ("GRID", (0,0), (-1,-1), 0.5, colors.HexColor("#C7D3E0")),
    ("VALIGN", (0,0), (-1,-1), "MIDDLE"),
    ("LEFTPADDING", (0,0), (-1,-1), 10),
]))
story.append(cover_table)
story.append(Spacer(1, 25*mm))
story.append(Paragraph(
    "A record of practical exercises in RISC-V architecture, "
    "cross-compilation, simulation, assembly analysis, and processor verification.",
    styles["CenterCustom"]
))
story.append(PageBreak())

# INTRODUCTION
story.append(Paragraph("Workshop Introduction", styles["SectionTitle"]))
story.append(Paragraph(
    "This report documents the practical activities completed during a two-day "
    "VSDIAT RISC-V workshop. The exercises introduce the RISC-V instruction set "
    "architecture and demonstrate software compilation, simulation, debugging, "
    "ABI concepts, memory organization, and RTL-based processor verification.",
    styles["BodyCustom"]
))
story.append(Paragraph("Workshop Objectives", styles["PracticalTitle"]))
for item in [
    "Understand the fundamentals of RISC-V architecture and integer registers.",
    "Compile and execute C programs using native and RISC-V GCC toolchains.",
    "Analyze assembly instructions and application binary interface conventions.",
    "Use Spike for RISC-V simulation and debugging.",
    "Understand ELF sections, linker memory maps, and program memory allocation.",
    "Use Icarus Verilog to simulate the PicoRV32 processor RTL.",
    "Execute compiled RV32I firmware and verify the processor output."
]:
    story.append(Paragraph("&#8226; " + item, styles["BodyCustom"]))
story.append(Paragraph("Tools and Technologies", styles["PracticalTitle"]))
story.append(Paragraph(
    "Ubuntu Linux, GCC, RISC-V GCC, Spike, GNU Binutils, Icarus Verilog, "
    "VVP, PicoRV32 RTL, C, Assembly, and Verilog.",
    styles["BodyCustom"]
))
story.append(PageBreak())

# DAY 1
story.append(Paragraph("DAY 1: INTRODUCTION TO RISC-V", styles["SectionTitle"]))
story.append(Paragraph(
    "Day 1 covered native compilation, RISC-V cross-compilation, Spike simulation, "
    "assembly analysis, integer representation, and interactive debugging.",
    styles["BodyCustom"]
))
story.append(PageBreak())

day1 = [
    ("Native GCC Compilation and Execution",
     "Compile and execute a C program using the native GCC compiler.",
     "The sum_1_to_9.c program was compiled with GCC and executed in Ubuntu.",
     "The program printed the sum of integers from 1 to 9 as 45.",
     "01_Native_GCC.png"),
    ("RISC-V Cross-Compilation and Spike Simulation",
     "Cross-compile a C program for RISC-V and execute it using Spike.",
     "An RV32I ELF was generated for architecture verification. A separate RV64IMAC executable was used with the available 64-bit proxy kernel for Spike execution.",
     "Spike successfully executed the program and displayed the expected sum, 45.",
     "02_Spike_Simulation.png"),
    ("RISC-V Assembly Instruction Analysis",
     "Inspect the assembly instructions generated by the RISC-V compiler.",
     "GNU objdump was used to disassemble the main function and examine arithmetic, memory, branch, and jump instructions.",
     "The generated assembly instructions were successfully examined.",
     "03_Assembly_Instructions.png"),
    ("Integer Representation",
     "Understand positive and negative 32-bit integer representation.",
     "A C program displayed decimal, hexadecimal, and binary representations, including two's complement for negative values.",
     "Positive 45 was represented as 0x2D and negative 45 as 0xFFFFFFD3.",
     "04_Integer_Representation.png"),
    ("Spike Debugging",
     "Inspect processor state and execute instructions using the Spike debugger.",
     "The debugger was used to stop at main, inspect the program counter and registers, and execute instructions step by step.",
     "The program counter and register state were successfully inspected.",
     "05_Spike_Debugging.png"),
]

for i, (title, objective, details, result, image_name) in enumerate(day1, 1):
    add_practical(1, i, title, objective, details, result, image_name)

# DAY 2
story.append(Paragraph("DAY 2: ABI AND PROCESSOR VERIFICATION", styles["SectionTitle"]))
story.append(Paragraph(
    "Day 2 covered RISC-V ABI function calls, register conventions, assembly "
    "operations, memory allocation, RV32I compilation, and PicoRV32 RTL verification.",
    styles["BodyCustom"]
))
story.append(PageBreak())

day2 = [
    ("ABI Simulation",
     "Understand function calling conventions and return values using the RISC-V ABI.",
     "A C function calculated the sum from 1 to 9. The program was cross-compiled for RV64IMAC and executed using Spike.",
     "The ABI demonstration printed the expected result, 45.",
     "01_ABI_Simulation.png"),
    ("Sum of Numbers from 1 to 9",
     "Execute the official workshop sample using the RISC-V toolchain.",
     "The sum1ton.c sample was compiled for RV64IMAC and executed using Spike and the proxy kernel.",
     "The program printed: Sum from 1 to 9 is 45.",
     "02_ABI_Sum_1_to_9.png"),
    ("ABI Assembly Analysis",
     "Analyze function calls, argument passing, return values, and stack operations.",
     "Objdump was used to inspect main and sum_numbers, including a0, jal, stack operations, and return instructions.",
     "The function calling sequence and ABI-related assembly were examined successfully.",
     "03_ABI_Assembly.png"),
    ("Icarus Verilog Verification",
     "Verify the Verilog simulation tools.",
     "The Icarus Verilog compiler and VVP runtime versions were checked.",
     "Icarus Verilog 10.3 and its runtime were available for RTL simulation.",
     "04_Icarus_Verilog.png"),
    ("PicoRV32 CPU Verification",
     "Verify the PicoRV32 processor using a Verilog testbench.",
     "A compiled RV32I firmware program was loaded into testbench memory and executed by the PicoRV32 RTL.",
     "The processor generated the expected result of 45 at the memory-mapped output address.",
     "05_CPU_Verification.png"),
    ("RISC-V ABI Integer Registers",
     "Understand the 32 integer registers and their ABI names.",
     "The x0-x31 register names and their roles, including zero, return address, stack pointer, saved, temporary, and argument registers, were documented.",
     "The RV32I integer register conventions were successfully studied.",
     "06_ABI_32_Registers.png"),
    ("RISC-V Assembly Operations",
     "Examine machine instructions generated from the RV32I firmware.",
     "Objdump was used to analyze ADD, ADDI, LW, SW, BGEU, LUI, JAL, and JALR instructions.",
     "The firmware's RV32I instruction sequence was successfully analyzed.",
     "07_Assembly_Operations.png"),
    ("Memory Allocation",
     "Understand program memory organization using ELF sections and linker information.",
     "Readelf, nm, and the linker map were used to inspect RAM, text, data, BSS, and stack symbols.",
     "The program used a 4 MB RAM region, with a 104-byte text section and stack top at 0x00400000.",
     "08_Memory_Allocation.png"),
    ("RV32I C Compilation",
     "Compile and verify a C program for the 32-bit RISC-V architecture.",
     "The generated ELF header and RISC-V attributes were inspected using readelf.",
     "The executable was confirmed as ELF32, little-endian, with the RV32I architecture attribute and ILP32 ABI.",
     "09_RV32_C_Compilation.png"),
    ("C Program Execution on PicoRV32",
     "Execute actual compiled C firmware on the PicoRV32 processor and verify its output.",
     "The RV32I firmware was loaded into the Verilog testbench and executed by the processor. The memory-mapped result was compared with the expected value.",
     "The CPU produced 45, matching the expected result. Verification status: PASS.",
     "10_C_Program_CPU_Verification.png"),
]

for i, (title, objective, details, result, image_name) in enumerate(day2, 1):
    add_practical(2, i, title, objective, details, result, image_name)

# TECHNICAL NOTE AND CONCLUSION
story.append(Paragraph("Technical Notes", styles["SectionTitle"]))
story.append(Paragraph(
    "The available Spike proxy kernel was a 64-bit RISC-V executable. "
    "Consequently, the Spike demonstrations used RV64IMAC. A separate RV32I "
    "firmware was compiled with the ILP32 ABI and executed on the PicoRV32 RTL. "
    "The PicoRV32 verification used compiled C firmware rather than hardcoded "
    "processor instructions.",
    styles["BodyCustom"]
))
story.append(Paragraph("Overall Conclusion", styles["SectionTitle"]))
story.append(Paragraph(
    "The two-day workshop provided practical experience in RISC-V architecture, "
    "native and cross-compilation, assembly analysis, ABI conventions, integer "
    "representation, memory organization, ISA simulation, debugging, and RTL "
    "verification. The final PicoRV32 simulation successfully executed the "
    "compiled RV32I C firmware and produced the expected result of 45.",
    styles["BodyCustom"]
))
story.append(Spacer(1, 12))
story.append(Paragraph(
    "<b>Final Processor Verification: PASS</b>",
    styles["CenterCustom"]
))

doc.build(story, onFirstPage=footer, onLaterPages=footer)

print("PDF report created successfully:")
print(OUTPUT)
print("All report sections and screenshot paths have been processed.")
