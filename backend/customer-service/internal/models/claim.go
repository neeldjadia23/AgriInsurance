package models

import "time"

type Claim struct {
	ID            string    `json:"id"`
	PolicyID      string    `json:"policy_id"`
	LossType      string    `json:"loss_type"`
	Description   string    `json:"description"`
	EstimatedLoss float64   `json:"estimated_loss"`
	Status        string    `json:"status"`
	CreatedAt     time.Time `json:"created_at"`
	UpdatedAt     time.Time `json:"updated_at"`
}

type CreateClaimRequest struct {
	PolicyID      string  `json:"policy_id" binding:"required"`
	LossType      string  `json:"loss_type" binding:"required"`
	Description   string  `json:"description" binding:"required"`
	EstimatedLoss float64 `json:"estimated_loss" binding:"required"`
}

type ClaimResponse struct {
	ID            string  `json:"id"`
	PolicyID      string  `json:"policy_id"`
	LossType      string  `json:"loss_type"`
	Description   string  `json:"description"`
	EstimatedLoss float64 `json:"estimated_loss"`
	Status        string  `json:"status"`
}
