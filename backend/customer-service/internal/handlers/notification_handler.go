package handlers

import (
	"net/http"
"database/sql"
	"github.com/gin-gonic/gin"

	"github.com/agrisompo/customer-service/internal/services"
)

type NotificationHandler struct {
	service *services.NotificationService
}

func NewNotificationHandler(
	service *services.NotificationService,
) *NotificationHandler {

	return &NotificationHandler{
		service: service,
	}
}

func (h *NotificationHandler) GetNotifications(
	c *gin.Context,
) {

	farmerID := c.Query("farmerId")

	notifications, err :=
		h.service.GetNotifications(farmerID)

	if err != nil {
		c.JSON(
			http.StatusInternalServerError,
			gin.H{"error": err.Error()},
		)
		return
	}

	c.JSON(http.StatusOK, notifications)
}

func (h *NotificationHandler) MarkAsRead(
	c *gin.Context,
) {

	notificationID := c.Param("id")

	err := h.service.MarkAsRead(notificationID)

	if err != nil {

		if err == sql.ErrNoRows {

			c.JSON(
				http.StatusNotFound,
				gin.H{
					"error": "notification not found",
				},
			)
			return
		}

		c.JSON(
			http.StatusInternalServerError,
			gin.H{
				"error": err.Error(),
			},
		)
		return
	}

	c.JSON(
		http.StatusOK,
		gin.H{
			"message": "notification marked as read",
		},
	)
}

func (h *NotificationHandler) GetUnreadCount(
	c *gin.Context,
) {

	farmerID := c.Query("farmerId")

	count, err :=
		h.service.GetUnreadCount(farmerID)

	if err != nil {

		c.JSON(
			http.StatusInternalServerError,
			gin.H{"error": err.Error()},
		)

		return
	}

	c.JSON(
		http.StatusOK,
		gin.H{
			"unread_count": count,
		},
	)
}