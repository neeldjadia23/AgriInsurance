package models

// Field represents a land plot with GIS coordinates
type Field struct {
	ID          string        `json:"id"`
	FarmerID    string        `json:"farmer_id"`
	FarmerName  string        `json:"farmer_name"`
	CropType    string        `json:"crop_type"`
	AreaAcres   float64       `json:"area_acres"`
	Coordinates [][]float64   `json:"coordinates"`
	Village     string        `json:"village"`
	District    string        `json:"district"`
	State       string        `json:"state"`
}

// FieldResponse is the response model for field queries
type FieldResponse struct {
	ID          string        `json:"id"`
	FarmerID    string        `json:"farmer_id"`
	FarmerName  string        `json:"farmer_name"`
	CropType    string        `json:"crop_type"`
	AreaAcres   float64       `json:"area_acres"`
	Coordinates [][]float64   `json:"coordinates"`
	Village     string        `json:"village"`
	District    string        `json:"district"`
	State       string        `json:"state"`
}

// FieldListResponse wraps the fields list
type FieldListResponse struct {
	Fields []FieldResponse `json:"fields"`
	Total  int             `json:"total"`
}

// FieldGeoJSON represents a field in GeoJSON format for mapping
type FieldGeoJSON struct {
	Type     string                 `json:"type"`
	Features []FieldGeoJSONFeature  `json:"features"`
}

// FieldGeoJSONFeature represents a single GeoJSON feature
type FieldGeoJSONFeature struct {
	Type       string                 `json:"type"`
	Geometry   FieldGeometry          `json:"geometry"`
	Properties FieldGeoJSONProperties `json:"properties"`
}

// FieldGeometry represents GeoJSON geometry
type FieldGeometry struct {
	Type        string      `json:"type"`
	Coordinates [][][]float64 `json:"coordinates"`
}

// FieldGeoJSONProperties represents GeoJSON properties
type FieldGeoJSONProperties struct {
	ID         string  `json:"id"`
	FarmerID   string  `json:"farmer_id"`
	FarmerName string  `json:"farmer_name"`
	CropType   string  `json:"crop_type"`
	AreaAcres  float64 `json:"area_acres"`
	Village    string  `json:"village"`
	District   string  `json:"district"`
}
