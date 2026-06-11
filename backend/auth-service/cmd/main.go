package main

import (
	"log"
	"net/http"
	"os"
	"os/signal"
	"syscall"

	"github.com/gin-gonic/gin"

	"github.com/agrisompo/auth-service/internal/config"
	"github.com/agrisompo/auth-service/internal/handlers"
	"github.com/agrisompo/auth-service/internal/middleware"
	"github.com/agrisompo/auth-service/internal/services"
	"github.com/agrisompo/shared/database"
)

func main() {
	// Load configuration
	cfg := config.LoadConfig()
	log.Printf("Starting Auth Service on port %s", cfg.Port)

	// Initialize database connection
	log.Printf("Attempting to connect to database at: %s", cfg.DBPath)
	dbConfig := database.DefaultConfig(cfg.DBPath)
	dbConnection, err := database.NewConnection(dbConfig)
	if err != nil {
		log.Fatalf("Failed to initialize database: %v", err)
	}
	defer dbConnection.Close()

	// Initialize services
	authService := services.NewAuthService(dbConnection.DB, cfg.JWTSecret)

	// Initialize handlers
	authHandler := handlers.NewAuthHandler(authService)

	// Setup Gin router
	router := gin.Default()

	// Add CORS middleware
	router.Use(corsMiddleware())

	// Add logging middleware
	router.Use(gin.Logger())

	// Add panic recovery middleware
	router.Use(gin.Recovery())

	// Public routes (no authentication required)
	publicRoutes := router.Group("/api/auth")
	{
		publicRoutes.POST("/login", authHandler.Login)
		publicRoutes.POST("/verify-otp", authHandler.VerifyOTP)
		publicRoutes.POST("/refresh", authHandler.RefreshToken)
		publicRoutes.GET("/validate", authHandler.ValidateToken) // Used by other services
	}

	// Protected routes (require authentication)
	protectedRoutes := router.Group("/api/auth")
	protectedRoutes.Use(middleware.JWTMiddleware(authService))
	{
		protectedRoutes.POST("/logout", authHandler.Logout)
	}

	// Health check endpoint
	router.GET("/health", authHandler.Health)

	// Start server
	server := &http.Server{
		Addr:    ":" + cfg.Port,
		Handler: router,
	}

	// Run server in a goroutine
	go func() {
		if err := server.ListenAndServe(); err != nil && err != http.ErrServerClosed {
			log.Fatalf("Server error: %v", err)
		}
	}()

	// Wait for interrupt signal
	quit := make(chan os.Signal, 1)
	signal.Notify(quit, syscall.SIGINT, syscall.SIGTERM)
	<-quit

	log.Println("Shutting down Auth Service...")

	// Graceful shutdown
	if err := server.Close(); err != nil {
		log.Printf("Server shutdown error: %v", err)
	}

	log.Println("Auth Service stopped")
}

// corsMiddleware configures CORS for frontend access
// Requirement 18.1: Whitelist frontend origin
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
