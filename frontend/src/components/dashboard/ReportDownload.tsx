import React, { useState, useRef } from 'react';
import { jsPDF } from 'jspdf';
import html2canvas from 'html2canvas';
import { Chart as ChartJS, ArcElement, Tooltip, Legend, CategoryScale, LinearScale, BarElement, Title } from 'chart.js';
import { Pie, Bar } from 'react-chartjs-2';
import {
  Box,
  Button,
  Card,
  CardContent,
  CardHeader,
  Dialog,
  DialogActions,
  DialogContent,
  DialogTitle,
  FormControl,
  Grid,
  InputLabel,
  MenuItem,
  Select,
  TextField,
  Alert,
  CircularProgress,
  Stack,
} from '@mui/material';
import DownloadIcon from '@mui/icons-material/Download';
import { gisService } from '../../services/gisService';

interface ReportFilters {
  district: string;
  cropType: string;
  farmerName: string;
}

interface FieldData {
  id: string;
  farmer_id: string;
  farmer_name: string;
  survey_number: string;
  village: string;
  district: string;
  area_acres: number;
  crop_type: string;
  coordinates: [number, number][];
}

// Register Chart.js components
ChartJS.register(ArcElement, Tooltip, Legend, CategoryScale, LinearScale, BarElement, Title);

// Helper function to generate chart as image
const captureChartImage = async (element: HTMLElement | null): Promise<string | null> => {
  if (!element) return null;
  try {
    const canvas = await html2canvas(element, {
      scale: 2,
      useCORS: true,
      allowTaint: true,
      logging: false,
    });
    return canvas.toDataURL('image/png');
  } catch (error) {
    console.error('Error capturing chart:', error);
    return null;
  }
};

export const ReportDownload: React.FC<{
  mapRef: React.RefObject<HTMLDivElement>;
  fieldsData: FieldData[];
  districts: string[];
  cropTypes: string[];
  farmers: Array<{ id: string; name: string }>;
}> = ({ mapRef, fieldsData, districts, cropTypes, farmers }) => {
  const [openDialog, setOpenDialog] = useState(false);
  const [loading, setLoading] = useState(false);
  const [filters, setFilters] = useState<ReportFilters>({
    district: '',
    cropType: '',
    farmerName: '',
  });
  const chartContainerRef = useRef<HTMLDivElement>(null);

  const filteredFields = fieldsData.filter((field) => {
    return (
      (!filters.district || field.district === filters.district) &&
      (!filters.cropType || field.crop_type === filters.cropType) &&
      (!filters.farmerName || field.farmer_name === filters.farmerName)
    );
  });

  const downloadReport = async () => {
    setLoading(true);
    try {
      const pdf = new jsPDF('p', 'mm', 'a4');
      const pageWidth = pdf.internal.pageSize.getWidth();
      const pageHeight = pdf.internal.pageSize.getHeight();
      const margin = 12;
      const contentWidth = pageWidth - (2 * margin);
      let yPosition = 12;

      // ===== HEADER =====
      pdf.setFillColor(44, 62, 80);
      pdf.rect(0, 0, pageWidth, 28, 'F');
      
      pdf.setFontSize(24);
      pdf.setFont('helvetica', 'bold');
      pdf.setTextColor(255, 255, 255);
      pdf.text('AgriSompo', margin, 10);
      
      pdf.setFontSize(10);
      pdf.setFont('helvetica', 'normal');
      pdf.text('Field Report & Analysis', margin, 18);
      
      pdf.setFontSize(7);
      pdf.setTextColor(200, 200, 200);
      pdf.text(`Generated: ${new Date().toLocaleString()}`, pageWidth - margin, 18, { align: 'right' });

      yPosition = 35;

      // ===== MAP IMAGE (with field polygons) =====
      if (mapRef.current) {
        try {
          // Wait for map and tiles to fully load
          await new Promise(resolve => setTimeout(resolve, 3000));
          
          const leafletContainer = mapRef.current.querySelector('.leaflet-container') as HTMLElement;
          if (leafletContainer) {
            const canvas = await html2canvas(leafletContainer, {
              scale: 1,
              useCORS: true,
              allowTaint: true,
              logging: false,
              backgroundColor: '#ffffff',
              imageTimeout: 0,
            });
            
            const imgData = canvas.toDataURL('image/png');
            const canvasWidth = canvas.width;
            const canvasHeight = canvas.height;
            const aspectRatio = canvasWidth / canvasHeight;
            
            // Fit map to page with proper aspect ratio (no stretching)
            let mapWidth = contentWidth;
            let mapHeight = mapWidth / aspectRatio;
            
            // Ensure it doesn't exceed available space
            if (mapHeight > 80) {
              mapHeight = 80;
              mapWidth = mapHeight * aspectRatio;
            }
            
            // Center horizontally
            const xOffset = margin + (contentWidth - mapWidth) / 2;
            pdf.addImage(imgData, 'PNG', xOffset, yPosition, mapWidth, mapHeight);
            yPosition += mapHeight + 10;
          }
        } catch (error) {
          console.error('Error capturing map:', error);
        }
      }

      // ===== REPORT FILTERS =====
      pdf.setFont('helvetica', 'bold');
      pdf.setFontSize(10);
      pdf.setTextColor(44, 62, 80);
      pdf.text('Report Filters', margin, yPosition);
      yPosition += 5;

      pdf.setFontSize(8);
      pdf.setFont('helvetica', 'normal');
      pdf.setTextColor(100, 100, 100);
      const filterText = `District: ${filters.district || 'All'}  •  Crop Type: ${filters.cropType || 'All'}  •  Farmer: ${filters.farmerName || 'All'}`;
      pdf.text(filterText, margin, yPosition);
      yPosition += 8;

      // ===== SUMMARY STATISTICS =====
      pdf.setFont('helvetica', 'bold');
      pdf.setFontSize(10);
      pdf.setTextColor(44, 62, 80);
      pdf.text('Summary Statistics', margin, yPosition);
      yPosition += 7;

      const totalAcreage = filteredFields.reduce((sum, f) => sum + f.area_acres, 0);
      const avgAcreage = filteredFields.length > 0 ? (totalAcreage / filteredFields.length) : 0;
      
      const cropDistribution: Record<string, number> = {};
      const districtDistribution: Record<string, number> = {};
      filteredFields.forEach((field) => {
        cropDistribution[field.crop_type] = (cropDistribution[field.crop_type] || 0) + 1;
        districtDistribution[field.district] = (districtDistribution[field.district] || 0) + 1;
      });

      // Statistics boxes
      const boxWidth = (contentWidth - 6) / 3;
      const boxHeight = 18;

      // Box 1: Total Fields
      pdf.setFillColor(230, 245, 255);
      pdf.setDrawColor(52, 152, 219);
      pdf.setLineWidth(0.5);
      pdf.rect(margin, yPosition, boxWidth, boxHeight, 'F');
      pdf.rect(margin, yPosition, boxWidth, boxHeight);
      pdf.setFontSize(14);
      pdf.setFont('helvetica', 'bold');
      pdf.setTextColor(52, 152, 219);
      pdf.text(String(filteredFields.length), margin + boxWidth / 2, yPosition + 9, { align: 'center' });
      pdf.setFontSize(7);
      pdf.setFont('helvetica', 'normal');
      pdf.setTextColor(100, 100, 100);
      pdf.text('Total Fields', margin + boxWidth / 2, yPosition + 15, { align: 'center' });

      // Box 2: Total Acreage
      pdf.setFillColor(240, 255, 240);
      pdf.setDrawColor(46, 204, 113);
      pdf.rect(margin + boxWidth + 3, yPosition, boxWidth, boxHeight, 'F');
      pdf.rect(margin + boxWidth + 3, yPosition, boxWidth, boxHeight);
      pdf.setFontSize(14);
      pdf.setFont('helvetica', 'bold');
      pdf.setTextColor(46, 204, 113);
      pdf.text(totalAcreage.toFixed(1), margin + boxWidth * 1.5 + 3, yPosition + 9, { align: 'center' });
      pdf.setFontSize(7);
      pdf.setFont('helvetica', 'normal');
      pdf.setTextColor(100, 100, 100);
      pdf.text('Total Acres', margin + boxWidth * 1.5 + 3, yPosition + 15, { align: 'center' });

      // Box 3: Average Acreage
      pdf.setFillColor(255, 250, 240);
      pdf.setDrawColor(230, 126, 34);
      pdf.rect(margin + boxWidth * 2 + 6, yPosition, boxWidth, boxHeight, 'F');
      pdf.rect(margin + boxWidth * 2 + 6, yPosition, boxWidth, boxHeight);
      pdf.setFontSize(14);
      pdf.setFont('helvetica', 'bold');
      pdf.setTextColor(230, 126, 34);
      pdf.text(avgAcreage.toFixed(2), margin + boxWidth * 2.5 + 6, yPosition + 9, { align: 'center' });
      pdf.setFontSize(7);
      pdf.setFont('helvetica', 'normal');
      pdf.setTextColor(100, 100, 100);
      pdf.text('Avg Acres', margin + boxWidth * 2.5 + 6, yPosition + 15, { align: 'center' });

      yPosition += 23;

      // ===== KEY INSIGHTS =====
      pdf.setFont('helvetica', 'bold');
      pdf.setFontSize(10);
      pdf.setTextColor(44, 62, 80);
      pdf.text('Key Insights', margin, yPosition);
      yPosition += 5;

      pdf.setFontSize(7);
      pdf.setFont('helvetica', 'normal');
      pdf.setTextColor(80, 80, 80);
      const topCrop = Object.keys(cropDistribution).sort((a, b) => cropDistribution[b] - cropDistribution[a])[0] || 'N/A';
      const topDistrict = Object.keys(districtDistribution).sort((a, b) => districtDistribution[b] - districtDistribution[a])[0] || 'N/A';
      
      const insightLines = [
        `• Top Crop: ${topCrop} (${cropDistribution[topCrop] || 0} fields)`,
        `• Primary District: ${topDistrict} (${districtDistribution[topDistrict] || 0} fields)`,
        `• Average Field Size: ${avgAcreage.toFixed(2)} acres`,
        `• Total Coverage: ${totalAcreage.toFixed(1)} acres`,
      ];

      insightLines.forEach((line) => {
        pdf.text(line, margin, yPosition);
        yPosition += 4;
      });

      yPosition += 3;

      // Page break if needed before field table
      if (yPosition > pageHeight - 60) {
        pdf.addPage();
        yPosition = 15;
      }

      // ===== FIELD DETAILS TABLE =====
      pdf.setFont('helvetica', 'bold');
      pdf.setFontSize(10);
      pdf.setTextColor(44, 62, 80);
      pdf.text('Field Details', margin, yPosition);
      yPosition += 7;

      // Table setup - 9 columns
      const colX = [margin, margin + 12, margin + 24, margin + 34, margin + 44, margin + 54, margin + 62, margin + 72, margin + 80];
      const headers = ['ID', 'Farmer', 'Crop', 'Area', 'Village', 'District', 'Status', 'Survey #', 'Notes'];

      // Header row
      pdf.setFillColor(44, 62, 80);
      pdf.rect(margin, yPosition - 3, contentWidth, 6, 'F');
      pdf.setDrawColor(44, 62, 80);
      pdf.setLineWidth(0.3);
      pdf.rect(margin, yPosition - 3, contentWidth, 6);
      
      pdf.setTextColor(255, 255, 255);
      pdf.setFontSize(7);
      pdf.setFont('helvetica', 'bold');
      headers.forEach((header) => {
        const idx = headers.indexOf(header);
        pdf.text(header, colX[idx], yPosition, { maxWidth: 8 });
      });

      yPosition += 6;

      // Data rows
      pdf.setTextColor(50, 50, 50);
      pdf.setFont('helvetica', 'normal');
      pdf.setFontSize(6.5);

      filteredFields.forEach((field, index) => {
        // Page break management
        if (yPosition + 4 > pageHeight - 8) {
          pdf.addPage();
          yPosition = 12;

          // Repeat header
          pdf.setFillColor(44, 62, 80);
          pdf.rect(margin, yPosition - 3, contentWidth, 6, 'F');
          pdf.setDrawColor(44, 62, 80);
          pdf.setLineWidth(0.3);
          pdf.rect(margin, yPosition - 3, contentWidth, 6);
          pdf.setTextColor(255, 255, 255);
          pdf.setFontSize(7);
          pdf.setFont('helvetica', 'bold');
          headers.forEach((header) => {
            const idx = headers.indexOf(header);
            pdf.text(header, colX[idx], yPosition, { maxWidth: 8 });
          });
          yPosition += 6;
          pdf.setTextColor(50, 50, 50);
          pdf.setFont('helvetica', 'normal');
          pdf.setFontSize(6.5);
        }

        // Alternating row background
        if (index % 2 === 0) {
          pdf.setFillColor(245, 245, 245);
          pdf.rect(margin, yPosition - 3, contentWidth, 4, 'F');
        }

        // Row border
        pdf.setDrawColor(200, 200, 200);
        pdf.setLineWidth(0.2);
        pdf.rect(margin, yPosition - 3, contentWidth, 4);

        // Row data
        const rowData = [
          field.id.slice(-3),
          field.farmer_name.substring(0, 9),
          field.crop_type.substring(0, 8),
          field.area_acres.toFixed(1),
          field.village.substring(0, 7),
          field.district.substring(0, 7),
          'Active',
          field.survey_number,
          ''
        ];

        pdf.setTextColor(50, 50, 50);
        rowData.forEach((data, i) => {
          pdf.text(String(data), colX[i] + 0.5, yPosition, { maxWidth: 8 });
        });

        yPosition += 4;
      });

      // Summary footer
      yPosition += 3;
      pdf.setFontSize(7);
      pdf.setTextColor(120, 120, 120);
      pdf.text(`Total Fields: ${filteredFields.length}  |  Total Acreage: ${filteredFields.reduce((sum, f) => sum + f.area_acres, 0).toFixed(1)}  |  Generated: ${new Date().toLocaleDateString()}`, margin, yPosition);

      // Download PDF
      const fileName = `agri-report-${new Date().toISOString().split('T')[0]}.pdf`;
      pdf.save(fileName);
    } catch (error) {
      console.error('Error generating report:', error);
    } finally {
      setLoading(false);
    }
  };

  return (
    <>
      <Button
        variant="contained"
        startIcon={<DownloadIcon />}
        onClick={() => setOpenDialog(true)}
        sx={{ mb: 2 }}
      >
        Download Report
      </Button>

      <Dialog open={openDialog} onClose={() => setOpenDialog(false)} maxWidth="sm" fullWidth>
        <DialogTitle>Generate Field Report</DialogTitle>
        <DialogContent>
          <Stack spacing={2} sx={{ mt: 2 }}>
            <Alert severity="info">
              Select filters to include specific fields in your report. Leave blank for all fields.
            </Alert>

            <FormControl fullWidth>
              <InputLabel>District</InputLabel>
              <Select
                value={filters.district}
                onChange={(e) => setFilters({ ...filters, district: e.target.value })}
                label="District"
              >
                <MenuItem value="">All Districts</MenuItem>
                {districts.map((district) => (
                  <MenuItem key={district} value={district}>
                    {district}
                  </MenuItem>
                ))}
              </Select>
            </FormControl>

            <FormControl fullWidth>
              <InputLabel>Crop Type</InputLabel>
              <Select
                value={filters.cropType}
                onChange={(e) => setFilters({ ...filters, cropType: e.target.value })}
                label="Crop Type"
              >
                <MenuItem value="">All Crops</MenuItem>
                {cropTypes.map((crop) => (
                  <MenuItem key={crop} value={crop}>
                    {crop}
                  </MenuItem>
                ))}
              </Select>
            </FormControl>

            <FormControl fullWidth>
              <InputLabel>Farmer</InputLabel>
              <Select
                value={filters.farmerName}
                onChange={(e) => setFilters({ ...filters, farmerName: e.target.value })}
                label="Farmer"
              >
                <MenuItem value="">All Farmers</MenuItem>
                {farmers.map((farmer) => (
                  <MenuItem key={farmer.id} value={farmer.name}>
                    {farmer.name}
                  </MenuItem>
                ))}
              </Select>
            </FormControl>

            <Alert severity="success">
              {filteredFields.length} field(s) will be included in the report
            </Alert>
          </Stack>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setOpenDialog(false)}>Cancel</Button>
          <Button
            onClick={downloadReport}
            variant="contained"
            disabled={loading || filteredFields.length === 0}
            startIcon={loading ? <CircularProgress size={20} /> : <DownloadIcon />}
          >
            {loading ? 'Generating...' : 'Generate PDF'}
          </Button>
        </DialogActions>
      </Dialog>
    </>
  );
};
