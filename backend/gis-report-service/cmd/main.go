package main

import (
	"log"
	"net/http"

	"github.com/agrisompo/gis-report-service/internal/config"
	"github.com/agrisompo/gis-report-service/internal/handlers"
	"github.com/agrisompo/gis-report-service/internal/services"
	sharedConfig "github.com/agrisompo/shared/config"
	"github.com/gin-gonic/gin"
)

func main() {
	// Load .env file
	if err := sharedConfig.LoadEnvFile(); err != nil {
		log.Printf("Warning: Could not load .env file: %v", err)
	}

	// Get database path from config
	dbPath := sharedConfig.GetDbPath()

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
	reportService := services.NewReportService()

	reportHandler := handlers.NewReportHandler(
		gisService,
		reportService,
	)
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

	router.POST(
		"/api/reports/dashboard",
		reportHandler.GenerateDashboardReport,
	)
	router.POST(
		"/api/reports/filter",
		reportHandler.GenerateFilteredReport,
	)
	// Start server
	port := sharedConfig.GetEnv("GIS_SERVICE_PORT", "8083")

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
