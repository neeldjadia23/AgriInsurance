package handlers

import (
	"net/http"

	"github.com/gin-gonic/gin"

	"github.com/agrisompo/customer-service/internal/services"
)

type ReportHandler struct {
	service *services.ReportService
}

func NewReportHandler(service *services.ReportService) *ReportHandler {
	return &ReportHandler{
		service: service,
	}
}

func (h *ReportHandler) GetReports(c *gin.Context) {

	farmerID := c.Query("farmerId")

	reports, err := h.service.GetReportsByFarmer(farmerID)

	if err != nil {
		c.JSON(http.StatusInternalServerError,
			gin.H{"error": err.Error()})
		return
	}

	c.JSON(http.StatusOK, reports)
}