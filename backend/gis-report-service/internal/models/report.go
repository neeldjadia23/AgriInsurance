package models

type ReportRequest struct {
	FieldID string `json:"field_id"`
}

type ReportResponse struct {
	Message string `json:"message"`
	File    string `json:"file"`
}
