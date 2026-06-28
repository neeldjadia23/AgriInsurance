package handlers

import (
	"net/http"

	"github.com/agrisompo/customer-service/internal/models"
	"github.com/agrisompo/customer-service/internal/services"
	"github.com/gin-gonic/gin"
	"github.com/google/uuid"
)

type PolicyHandler struct {
	service *services.PolicyService
}

func NewPolicyHandler(service *services.PolicyService) *PolicyHandler {
	return &PolicyHandler{
		service: service,
	}
}

func (h *PolicyHandler) GetPolicies(c *gin.Context) {

	farmerID := c.Query("farmerId")

	policies, err := h.service.GetPoliciesByFarmer(farmerID)

	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{
			"error": err.Error(),
		})
		return
	}

	c.JSON(http.StatusOK, policies)
}

func (h *PolicyHandler) GetPolicy(c *gin.Context) {

	id := c.Param("id")

	policy, err := h.service.GetPolicyByID(id)

	if err != nil {

		c.JSON(http.StatusNotFound, gin.H{
			"error": "policy not found",
		})

		return
	}

	c.JSON(http.StatusOK, policy)
}

func (h *PolicyHandler) CreateChangeRequest(c *gin.Context) {

	policyID := c.Param("id")

	var req models.PolicyChangeRequest

	if err := c.ShouldBindJSON(&req); err != nil {

		c.JSON(http.StatusBadRequest, gin.H{
			"error": err.Error(),
		})

		return
	}

	req.ID = uuid.New().String()
	req.PolicyID = policyID

	err := h.service.CreateChangeRequest(req)

	if err != nil {

		c.JSON(http.StatusInternalServerError, gin.H{
			"error": err.Error(),
		})

		return
	}

	c.JSON(http.StatusCreated, gin.H{
		"message": "change request created",
	})
}

func (h *PolicyHandler) CreateCancellationRequest(c *gin.Context) {

	policyID := c.Param("id")

	var req models.CancellationRequest

	if err := c.ShouldBindJSON(&req); err != nil {

		c.JSON(http.StatusBadRequest, gin.H{
			"error": err.Error(),
		})

		return
	}

	req.ID = uuid.New().String()
	req.PolicyID = policyID

	err := h.service.CreateCancellationRequest(req)

	if err != nil {

		c.JSON(http.StatusInternalServerError, gin.H{
			"error": err.Error(),
		})

		return
	}

	c.JSON(http.StatusCreated, gin.H{
		"message": "cancellation request submitted",
	})
}
