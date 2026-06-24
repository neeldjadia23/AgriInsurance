package services

import (
	"fmt"
	"os/exec"

	"github.com/jung-kurt/gofpdf"
)

type ReportService struct{}

func NewReportService() *ReportService {
	return &ReportService{}
}


func (s *ReportService) GenerateDashboardPDF(
	token string,
) error {

	cmd := exec.Command(
		"node",
		"../../frontend/scripts/capture-dashboard.cjs",
		token,
	)

	output, err := cmd.CombinedOutput()
fmt.Println("PLAYWRIGHT OUTPUT:")
fmt.Println(string(output))
	if err != nil {
		return fmt.Errorf(
			"dashboard screenshot failed: %v\n%s",
			err,
			string(output),
		)
	}

	pdf := gofpdf.New("P", "mm", "A4", "")
	pdf.AddPage()

	pdf.SetFont("Arial", "B", 18)
	pdf.Cell(0, 10, "Agricultural Insurance Dashboard Report")
	pdf.Ln(20)

	pdf.Image(
		"../../frontend/screenshots/dashboard.png",
		10,
		pdf.GetY(),
		190,
		0,
		false,
		"",
		0,
		"",
	)

	return pdf.OutputFileAndClose(
		"reports/dashboard_report.pdf",
	)
}

func (s *ReportService) GenerateFilteredPDF(
    district string,
    crop string,
    farmer string,
) error {

    cmd := exec.Command(
        "node",
        "../../frontend/scripts/capture-map.cjs",
        district,
        crop,
        farmer,
    )

    output, err := cmd.CombinedOutput()

    fmt.Println(string(output))

    if err != nil {
        return fmt.Errorf(
            "screenshot generation failed: %v\n%s",
            err,
            string(output),
        )
    }

    pdf := gofpdf.New("P", "mm", "A4", "")
    pdf.AddPage()

    pdf.SetFont("Arial", "B", 18)
    pdf.Cell(0, 10, "Filtered GIS Report")
    pdf.Ln(20)

    pdf.Image(
        "../../frontend/screenshots/filtered-report.png",
        10,
        pdf.GetY(),
        190,
        0,
        false,
        "",
        0,
        "",
    )

    return pdf.OutputFileAndClose(
        "reports/filtered_report.pdf",
    )
}