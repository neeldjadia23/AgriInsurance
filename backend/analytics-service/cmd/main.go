package main

import (
	"fmt"
	"log"
	"net/http"
	"os"

	"github.com/agrisompo/analytics-service/internal/config"
	"github.com/agrisompo/analytics-service/internal/handlers"
	"github.com/agrisompo/analytics-service/internal/services"
	"github.com/gin-gonic/gin"
)

func main() {
	// Get database path from environment or use default
	dbPath := os.Getenv("DB_PATH")
	if dbPath == "" {
		dbPath = "../../agri-insurance.db"
	}

	// Initialize database connection
	db, err := config.GetDatabase(dbPath)
	if err != nil {
		log.Fatalf("Failed to initialize database: %v", err)
	}
	defer db.Close()

	// Initialize service
	analyticsService := services.NewAnalyticsService(db)

	// Initialize handler
	analyticsHandler := handlers.NewAnalyticsHandler(analyticsService)

	// Setup Gin router
	router := gin.Default()

	// CORS middleware
	router.Use(corsMiddleware())

	// Routes
	router.GET("/health", analyticsHandler.Health)
	router.GET("/api/dashboard", analyticsHandler.GetDashboard)
	router.GET("/api/policies", analyticsHandler.GetPolicies)
	router.GET("/api/policies/:id", analyticsHandler.GetPolicyByID)
	router.GET("/api/overview", analyticsHandler.GetOverview)
	router.GET("/api/filter-options", analyticsHandler.GetFilterOptions)

	// Start server
	port := os.Getenv("PORT")
	if port == "" {
		port = "8082"
	}

	log.Printf("Analytics service starting on port %s\n", port)
	if err := router.Run(":" + port); err != nil && err != http.ErrServerClosed {
		log.Fatalf("Failed to start server: %v", err)
	}
}

// corsMiddleware returns a CORS middleware
func corsMiddleware() gin.HandlerFunc {
	return func(c *gin.Context) {
		c.Writer.Header().Set("Access-Control-Allow-Origin", "*")
		c.Writer.Header().Set("Access-Control-Allow-Credentials", "true")
		c.Writer.Header().Set("Access-Control-Allow-Headers", "Content-Type, Authorization, Accept")
		c.Writer.Header().Set("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS")

		if c.Request.Method == "OPTIONS" {
			c.AbortWithStatus(http.StatusNoContent)
			return
		}

		c.Next()
	}
}
