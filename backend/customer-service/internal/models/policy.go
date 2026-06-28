package models

type Policy struct {
	ID             string  `json:"id"`
	PolicyNumber   string  `json:"policy_number"`
	CropType       string  `json:"crop_type"`
	PlanType       string  `json:"plan_type"`
	CoverageLevel  string  `json:"coverage_level"`
	PremiumAmount  float64 `json:"premium_amount"`
	CoverageAmount float64 `json:"coverage_amount"`
	Status         string  `json:"status"`
	StartDate      string  `json:"start_date"`
	EndDate        string  `json:"end_date"`
	LandPlotID     string  `json:"land_plot_id"`
}
