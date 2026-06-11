package config

import (
	"os"
)

// Config holds the application configuration
type Config struct {
	DBPath    string
	JWTSecret string
	Port      string
}

// LoadConfig loads configuration from environment variables
func LoadConfig() *Config {
	return &Config{
		DBPath:    getEnv("DB_PATH", "../../../agri-insurance.db"), // Default to root path
		JWTSecret: getEnv("JWT_SECRET", "your-secret-key-change-in-production-min-256-bits"),
		Port:      getEnv("AUTH_PORT", "8001"),
	}
}

// getEnv gets an environment variable with a default value
func getEnv(key, defaultValue string) string {
	if value := os.Getenv(key); value != "" {
		return value
	}
	return defaultValue
}
