package main

import (
	"log"
	"net/http"
	"os"

	"github.com/agrisompo/gis-report-service/internal/config"
	"github.com/agrisompo/gis-report-service/internal/handlers"
	"github.com/agrisompo/gis-report-service/internal/services"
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
	gisService := services.NewGISService(db)

	// Initialize handler
	gisHandler := handlers.NewGISHandler(gisService)

	// Setup Gin router
	router := gin.Default()

	// CORS middleware
	router.Use(corsMiddleware())

	// Routes
	router.GET("/health", gisHandler.Health)

	// GIS field endpoints
	router.GET("/api/fields", gisHandler.GetAllFields)
	router.GET("/api/fields/farmer/:farmerID", gisHandler.GetFieldsByFarmer)
	router.GET("/api/fields/district/:district", gisHandler.GetFieldsByDistrict)
	router.GET("/api/fields/geojson", gisHandler.GetFieldsAsGeoJSON)
	router.POST("/api/fields/:id/coordinates", gisHandler.UpdateFieldCoordinates)

	// Start server
	port := os.Getenv("PORT")
	if port == "" {
		port = "8083"
	}

	log.Printf("GIS Report service starting on port %s\n", port)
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
