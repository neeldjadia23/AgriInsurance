package services

import (
	"database/sql"

	"github.com/agrisompo/customer-service/internal/models"
)

type PolicyService struct {
	db *sql.DB
}

func NewPolicyService(db *sql.DB) *PolicyService {
	return &PolicyService{
		db: db,
	}
}

func (s *PolicyService) GetPoliciesByFarmer(
	farmerID string,
) ([]models.Policy, error) {

	query := `
	SELECT
		id,
		policy_number,
		crop_type,
		plan_type,
		coverage_level,
		premium_amount,
		coverage_amount,
		status,
		start_date,
		end_date,
		land_plot_id
	FROM policies
	WHERE farmer_id = ?
	ORDER BY created_at DESC
	`

	rows, err := s.db.Query(query, farmerID)
	if err != nil {
		return nil, err
	}

	defer rows.Close()

	var policies []models.Policy

	for rows.Next() {

		var p models.Policy

		err := rows.Scan(
			&p.ID,
			&p.PolicyNumber,
			&p.CropType,
			&p.PlanType,
			&p.CoverageLevel,
			&p.PremiumAmount,
			&p.CoverageAmount,
			&p.Status,
			&p.StartDate,
			&p.EndDate,
			&p.LandPlotID,
		)

		if err != nil {
			return nil, err
		}

		policies = append(policies, p)
	}

	return policies, nil
}

func (s *PolicyService) GetPolicyByID(
	policyID string,
) (*models.Policy, error) {

	query := `
	SELECT
		id,
		policy_number,
		crop_type,
		plan_type,
		coverage_level,
		premium_amount,
		coverage_amount,
		status,
		start_date,
		end_date,
		land_plot_id
	FROM policies
	WHERE id = ?
	`

	var p models.Policy

	err := s.db.QueryRow(
		query,
		policyID,
	).Scan(
		&p.ID,
		&p.PolicyNumber,
		&p.CropType,
		&p.PlanType,
		&p.CoverageLevel,
		&p.PremiumAmount,
		&p.CoverageAmount,
		&p.Status,
		&p.StartDate,
		&p.EndDate,
		&p.LandPlotID,
	)

	if err != nil {
		return nil, err
	}

	return &p, nil
}

func (s *PolicyService) CreateChangeRequest(
	req models.PolicyChangeRequest,
) error {

	query := `
	INSERT INTO policy_change_requests
	(
		id,
		policy_id,
		request_type,
		current_value,
		requested_value,
		reason
	)
	VALUES (?, ?, ?, ?, ?, ?)
	`

	_, err := s.db.Exec(
		query,
		req.ID,
		req.PolicyID,
		req.RequestType,
		req.CurrentValue,
		req.RequestedValue,
		req.Reason,
	)

	return err
}

func (s *PolicyService) CreateCancellationRequest(
	req models.CancellationRequest,
) error {

	query := `
	INSERT INTO policy_cancellation_requests
	(
		id,
		policy_id,
		reason
	)
	VALUES (?, ?, ?)
	`

	_, err := s.db.Exec(
		query,
		req.ID,
		req.PolicyID,
		req.Reason,
	)

	return err
}
