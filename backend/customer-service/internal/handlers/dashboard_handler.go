package handlers

import (
	"net/http"

	"github.com/gin-gonic/gin"

	"github.com/agrisompo/customer-service/internal/services"
)

type DashboardHandler struct {
	service *services.DashboardService
}

func NewDashboardHandler(
	service *services.DashboardService,
) *DashboardHandler {

	return &DashboardHandler{
		service: service,
	}
}

func (h *DashboardHandler) GetDashboard(
	c *gin.Context,
) {

	farmerID := c.Query("farmerId")

	data, err :=
		h.service.GetDashboard(farmerID)

	if err != nil {

		c.JSON(
			http.StatusInternalServerError,
			gin.H{
				"error": err.Error(),
			},
		)
		return
	}

	c.JSON(http.StatusOK, data)
}