import { useEffect, useRef, useState } from "react";
import { CircularProgress, Stack, Typography } from "@mui/material";
import { MapContainer, TileLayer, useMap } from "react-leaflet";
import { useSearchParams } from "react-router-dom";
import { gisService } from "../../services/gisService";
import type { FieldData } from "../../types/field";
import L from "leaflet";

const cropColors: Record<string, string> = {
  Rice: "green",
  Wheat: "gold",
  Sugarcane: "purple",
  Cotton: "blue",
  Grapes: "purple",
  Vegetables: "orange",
  Onion: "yellow",
  Soybean: "brown",
  Strawberry: "pink",
};

function PolygonRenderer({ fields }: { fields: FieldData[] }) {
  const map = useMap();
  const layerGroupRef = useRef<L.FeatureGroup | null>(null);

  useEffect(() => {
    if (!map) return;

    if (layerGroupRef.current) {
      map.removeLayer(layerGroupRef.current);
    }

    layerGroupRef.current = L.featureGroup().addTo(map);

    fields.forEach((field) => {
      const coordinates: L.LatLngTuple[] = field.coordinates.map(
        ([lat, lon]) => [lat, lon]
      );

      const polygon = L.polygon(coordinates, {
        color: cropColors[field.crop_type] || "red",
        weight: 3,
        opacity: 1,
        fillOpacity: 0.4,
      });

      layerGroupRef.current!.addLayer(polygon);
    });

    const bounds = layerGroupRef.current.getBounds();

    if (bounds.isValid()) {
      map.fitBounds(bounds, {
        padding: [30, 30],
        maxZoom: 18,
      });
    }

    return () => {
      if (layerGroupRef.current) {
        map.removeLayer(layerGroupRef.current);
      }
    };
  }, [map, fields]);

  return null;
}

export function ReportMap() {
  const [searchParams] = useSearchParams();

  const district = searchParams.get("district");
  const cropType = searchParams.get("crop");
  const farmerName = searchParams.get("farmer");

  const [fields, setFields] = useState<FieldData[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

useEffect(() => {
  gisService
    .getFields()
    .then((response) => {
      const allFields = response.data.fields;

      const filteredFields = allFields.filter((field) => {
        const districtMatch =
          !district || field.district === district;

        const cropMatch =
          !cropType || field.crop_type === cropType;

        const farmerMatch =
          !farmerName || field.farmer_name === farmerName;

        return districtMatch && cropMatch && farmerMatch;
      });

      setFields(filteredFields);
    })
    .catch((err) => {
      setError(err.message || "Failed to load fields");
    })
    .finally(() => {
      setLoading(false);
    });
}, [district, cropType, farmerName]);

  if (loading) {
    return (
      <Stack
        alignItems="center"
        justifyContent="center"
        sx={{ height: "100vh" }}
      >
        <CircularProgress />
      </Stack>
    );
  }

  if (error) {
    return (
      <Typography color="error">
        {error}
      </Typography>
    );
  }

  return (
    <MapContainer
      center={[18.5814, 73.6897]}
      zoom={15}
      style={{
        width: "100vw",
        height: "100vh",
      }}
    >
      <TileLayer
        attribution="OpenStreetMap"
        url="https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png"
      />

      <PolygonRenderer fields={fields} />
    </MapContainer>
  );
}