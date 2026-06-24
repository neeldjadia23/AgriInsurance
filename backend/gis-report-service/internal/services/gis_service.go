package services

import (
	"database/sql"
	"encoding/json"
	"fmt"

	"github.com/agrisompo/gis-report-service/internal/models"
)

// GISService handles GIS and field operations
type GISService struct {
	db *sql.DB
}

// NewGISService creates a new GIS service
func NewGISService(db *sql.DB) *GISService {
	return &GISService{db: db}
}

type Geometry struct {
    Type        string          `json:"type"`
    Coordinates [][][]float64   `json:"coordinates"`
}

// GetAllFields returns all fields with their GIS data
func (s *GISService) GetAllFields() ([]models.FieldResponse, error) {
	query := `
		SELECT 
			lp.id,
			lp.farmer_id,
			f.name,
			lp.crop_type,
			lp.acreage_ha,
			lp.geometry,
			lp.village,
			lp.district,
			f.state
		FROM land_plots lp
		JOIN farmers f ON lp.farmer_id = f.id
		WHERE lp.geometry IS NOT NULL
		ORDER BY f.name, lp.crop_type
	`

	rows, err := s.db.Query(query)
	if err != nil {
		return nil, fmt.Errorf("failed to query fields: %w", err)
	}
	defer rows.Close()

	var fields []models.FieldResponse

	for rows.Next() {
		var f models.FieldResponse
		var coordJSON sql.NullString

		err := rows.Scan(
			&f.ID,
			&f.FarmerID,
			&f.FarmerName,
			&f.CropType,
			&f.AreaAcres,
			&coordJSON,
			&f.Village,
			&f.District,
			&f.State,
		)
		if err != nil {
			return nil, fmt.Errorf("failed to scan field: %w", err)
		}

		// Parse coordinates JSON
		// if coordJSON.Valid {
		// 	var coords [][]float64
		// 	if err := json.Unmarshal([]byte(coordJSON.String), &coords); err != nil {
		// 		return nil, fmt.Errorf("failed to parse coordinates: %w", err)
		// 	}
		// 	f.Coordinates = coords
		// }
		if coordJSON.Valid {
    var geo Geometry

    if err := json.Unmarshal([]byte(coordJSON.String), &geo); err != nil {
        return nil, fmt.Errorf("failed to parse geometry: %w", err)
    }

    if len(geo.Coordinates) > 0 {
        var coords [][]float64

        for _, point := range geo.Coordinates[0] {
            if len(point) >= 2 {
                coords = append(coords, []float64{
                    point[1], // latitude
                    point[0], // longitude
                })
            }
        }

        f.Coordinates = coords
    }
}

		fields = append(fields, f)
	}

	if err = rows.Err(); err != nil {
		return nil, fmt.Errorf("error iterating fields: %w", err)
	}

	return fields, nil
}

// GetFieldsByFarmer returns all fields for a specific farmer
func (s *GISService) GetFieldsByFarmer(farmerID string) ([]models.FieldResponse, error) {
	query := `
		SELECT 
			lp.id,
			lp.farmer_id,
			f.name,
			lp.crop_type,
			lp.acreage_ha,
			lp.geometry,
			lp.village,
			lp.district,
			f.state
		FROM land_plots lp
		JOIN farmers f ON lp.farmer_id = f.id
		WHERE lp.farmer_id = ? AND lp.geometry IS NOT NULL
		ORDER BY lp.crop_type
	`

	rows, err := s.db.Query(query, farmerID)
	if err != nil {
		return nil, fmt.Errorf("failed to query fields for farmer: %w", err)
	}
	defer rows.Close()

	var fields []models.FieldResponse

	for rows.Next() {
		var f models.FieldResponse
		var coordJSON sql.NullString

		err := rows.Scan(
			&f.ID,
			&f.FarmerID,
			&f.FarmerName,
			&f.CropType,
			&f.AreaAcres,
			&coordJSON,
			&f.Village,
			&f.District,
			&f.State,
		)
		if err != nil {
			return nil, fmt.Errorf("failed to scan field: %w", err)
		}

		if coordJSON.Valid {
			var coords [][]float64
			if err := json.Unmarshal([]byte(coordJSON.String), &coords); err != nil {
				return nil, fmt.Errorf("failed to parse coordinates: %w", err)
			}
			f.Coordinates = coords
		}

		fields = append(fields, f)
	}

	return fields, nil
}

// GetFieldsByDistrict returns all fields in a district
func (s *GISService) GetFieldsByDistrict(district string) ([]models.FieldResponse, error) {
	query := `
		SELECT 
			lp.id,
			lp.farmer_id,
			f.name,
			lp.crop_type,
			lp.acreage_ha,
			lp.geometry,
			lp.village,
			lp.district,
			f.state
		FROM land_plots lp
		JOIN farmers f ON lp.farmer_id = f.id
		WHERE lp.district = ? AND lp.geometry IS NOT NULL
		ORDER BY f.name
	`

	rows, err := s.db.Query(query, district)
	if err != nil {
		return nil, fmt.Errorf("failed to query fields by district: %w", err)
	}
	defer rows.Close()

	var fields []models.FieldResponse

	for rows.Next() {
		var f models.FieldResponse
		var coordJSON sql.NullString

		err := rows.Scan(
			&f.ID,
			&f.FarmerID,
			&f.FarmerName,
			&f.CropType,
			&f.AreaAcres,
			&coordJSON,
			&f.Village,
			&f.District,
			&f.State,
		)
		if err != nil {
			return nil, fmt.Errorf("failed to scan field: %w", err)
		}

		if coordJSON.Valid {
			var coords [][]float64
			if err := json.Unmarshal([]byte(coordJSON.String), &coords); err != nil {
				return nil, fmt.Errorf("failed to parse coordinates: %w", err)
			}
			f.Coordinates = coords
		}

		fields = append(fields, f)
	}

	return fields, nil
}

// GetFieldsAsGeoJSON returns all fields in GeoJSON format
func (s *GISService) GetFieldsAsGeoJSON() (*models.FieldGeoJSON, error) {
	fields, err := s.GetAllFields()
	if err != nil {
		return nil, err
	}

	geoJSON := &models.FieldGeoJSON{
		Type:     "FeatureCollection",
		Features: []models.FieldGeoJSONFeature{},
	}

	for _, f := range fields {
		// Convert coordinates to GeoJSON format (ring of coordinates)
		var geoCoords [][][]float64
		if len(f.Coordinates) > 0 {
			// Add the first coordinate at the end to close the polygon
			coords := append(f.Coordinates, f.Coordinates[0])
			geoCoords = append(geoCoords, coords)
		}

		feature := models.FieldGeoJSONFeature{
			Type: "Feature",
			Geometry: models.FieldGeometry{
				Type:        "Polygon",
				Coordinates: geoCoords,
			},
			Properties: models.FieldGeoJSONProperties{
				ID:         f.ID,
				FarmerID:   f.FarmerID,
				FarmerName: f.FarmerName,
				CropType:   f.CropType,
				AreaAcres:  f.AreaAcres,
				Village:    f.Village,
				District:   f.District,
			},
		}

		geoJSON.Features = append(geoJSON.Features, feature)
	}

	return geoJSON, nil
}

// UpdateFieldCoordinates updates coordinates for a field
func (s *GISService) UpdateFieldCoordinates(fieldID string, coordinates [][]float64) error {
	coordJSON, err := json.Marshal(coordinates)
	if err != nil {
		return fmt.Errorf("failed to marshal coordinates: %w", err)
	}

	query := `
		UPDATE land_plots
		SET coordinates = ?
		WHERE id = ?
	`

	result, err := s.db.Exec(query, string(coordJSON), fieldID)
	if err != nil {
		return fmt.Errorf("failed to update field coordinates: %w", err)
	}

	rows, err := result.RowsAffected()
	if err != nil {
		return fmt.Errorf("failed to get rows affected: %w", err)
	}

	if rows == 0 {
		return fmt.Errorf("field not found")
	}

	return nil
}


func (s *GISService) GetFieldByID(fieldID string) (*models.FieldResponse, error) {

	query := `
		SELECT
			lp.id,
			lp.farmer_id,
			f.name,
			lp.crop_type,
			lp.acreage_ha,
			lp.geometry,
			lp.village,
			lp.district,
			f.state
		FROM land_plots lp
		JOIN farmers f ON lp.farmer_id = f.id
		WHERE lp.id = ?
	`

	var field models.FieldResponse
	var coordJSON sql.NullString

	err := s.db.QueryRow(query, fieldID).Scan(
		&field.ID,
		&field.FarmerID,
		&field.FarmerName,
		&field.CropType,
		&field.AreaAcres,
		&coordJSON,
		&field.Village,
		&field.District,
		&field.State,
	)

	if err != nil {
		return nil, err
	}

	return &field, nil
}