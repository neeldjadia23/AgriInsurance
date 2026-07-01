package main

import (
	"log"

	"github.com/agrisompo/customer-service/internal/config"
	"github.com/agrisompo/customer-service/internal/handlers"
	"github.com/agrisompo/customer-service/internal/services"
	"github.com/gin-contrib/cors"
	"github.com/gin-gonic/gin"
)

func main() {

	db, err := config.NewDB("../../agri-insurance.db")

	if err != nil {
		log.Fatal(err)
	}

	router := gin.Default()
	router.Static("/reports", "./reports")
	router.Use(cors.New(cors.Config{
		AllowOrigins: []string{
			"http://localhost:3000",
			"http://localhost:3001",
			"http://127.0.0.1:3000",
			"http://127.0.0.1:3001",
		},
		AllowMethods: []string{
			"GET",
			"POST",
			"PUT",
			"DELETE",
			"OPTIONS",
		},
		AllowHeaders: []string{
			"Origin",
			"Content-Type",
			"Authorization",
		},
		AllowCredentials: true,
	}))
	reportService := services.NewReportService(db)
	policyService := services.NewPolicyService(db)
	farmerService := services.NewFarmerService(db)
	policyHandler := handlers.NewPolicyHandler(
		policyService,
	)
	notificationService :=
		services.NewNotificationService(db)
	claimService :=
		services.NewClaimService(db)
	dashboardService :=
		services.NewDashboardService(db)

	dashboardHandler :=
		handlers.NewDashboardHandler(
			dashboardService,
		)
	claimDocumentService :=
		services.NewClaimDocumentService(db)
	claimDocumentHandler :=
		handlers.NewClaimDocumentHandler(
			claimDocumentService,
		)
	claimHandler :=
		handlers.NewClaimHandler(claimService)
	notificationHandler :=
		handlers.NewNotificationHandler(notificationService)
	reportHandler := handlers.NewReportHandler(reportService)
	farmerHandler := handlers.NewFarmerHandler(farmerService)
	services.EnsureUploadDirectory()
	customer := router.Group("/api/customer")

	{
		customer.GET(
			"/farmers/:id",
			farmerHandler.GetProfile,
		)
		customer.GET(
			"/reports",
			reportHandler.GetReports,
		)
		customer.POST(
			"/claims/:id/documents",
			claimDocumentHandler.UploadDocument,
		)
		customer.GET(
			"/notifications/unread-count",
			notificationHandler.GetUnreadCount,
		)
		customer.GET(
			"/claims/:id/documents",
			claimDocumentHandler.GetDocuments,
		)
		customer.GET(
			"/dashboard",
			dashboardHandler.GetDashboard,
		)
		customer.GET(
			"/notifications",
			notificationHandler.GetNotifications,
		)
		customer.GET(
			"/claims",
			claimHandler.GetClaims,
		)

		customer.GET(
			"/claims/:id",
			claimHandler.GetClaim,
		)

		customer.POST(
			"/claims",
			claimHandler.CreateClaim,
		)
		customer.GET(
			"/farmers/:id/plots",
			farmerHandler.GetLandPlots,
		)

		customer.POST(
			"/farmers/profile-update",
			farmerHandler.UpdateProfileRequest,
		)

		customer.GET(
			"/policies",
			policyHandler.GetPolicies,
		)

		customer.GET(
			"/policies/:id",
			policyHandler.GetPolicy,
		)

		customer.POST(
			"/policies/:id/change-request",
			policyHandler.CreateChangeRequest,
		)

		customer.POST(
			"/policies/:id/cancel-request",
			policyHandler.CreateCancellationRequest,
		)
		customer.PUT(
			"/claims/:id/withdraw",
			claimHandler.WithdrawClaim,
		)
		customer.PUT(
			"/notifications/:id/read",
			notificationHandler.MarkAsRead,
		)
	}

	// ====== Underwriter Routes ======
	underwriter := router.Group("/api/underwriter")
	{
		underwriter.GET("/policies", policyHandler.GetAllPolicies)
		underwriter.POST("/policies", policyHandler.CreatePolicy)
		underwriter.PUT("/policies/:id", policyHandler.UpdatePolicy)
		underwriter.GET("/policies/:id", policyHandler.GetPolicy)
		underwriter.GET("/claims", claimHandler.GetAllClaims)
		underwriter.PUT("/claims/:id/status", claimHandler.UpdateClaimStatus)
		underwriter.GET("/farmers", policyHandler.GetAllFarmers)
		underwriter.GET("/farmers/:id/plots", policyHandler.GetPlotsByFarmer)
		underwriter.GET("/dashboard", dashboardHandler.GetDashboard)
	}

	router.Run(":8004")
}
