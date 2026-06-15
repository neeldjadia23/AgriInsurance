import { Alert, Box, Button, Paper, Stack, Typography } from '@mui/material';
import { Link as RouterLink } from 'react-router-dom';
import MapOutlinedIcon from '@mui/icons-material/MapOutlined';
import QueryStatsOutlinedIcon from '@mui/icons-material/QueryStatsOutlined';

export function HomePage() {
  return (
    <Stack spacing={3}>
      <Box>
        <Typography variant="h4" component="h1">
          Dashboard
        </Typography>
        <Typography color="text.secondary" sx={{ mt: 1 }}>
          Authenticated workspace
        </Typography>
      </Box>

      <Alert severity="success">Authentication flow is connected. Analytics and GIS data views are active.</Alert>

      <Box className="next-actions">
        <Paper elevation={0} className="action-panel">
          <QueryStatsOutlinedIcon color="primary" />
          <Typography variant="h6">Analytics</Typography>
          <Typography color="text.secondary">
            Metrics, coverage charts, farmer lists, and search will attach to the dashboard service.
          </Typography>
          <Button disabled variant="outlined">
            Pending service
          </Button>
        </Paper>
        <Paper elevation={0} className="action-panel">
          <MapOutlinedIcon color="primary" />
          <Typography variant="h6">GIS Map</Typography>
          <Typography color="text.secondary">
            Plot polygons, filters, popups, and report downloads are available on the GIS page.
          </Typography>
          <Button component={RouterLink} to="/dashboard/gis" variant="contained">
            Open GIS Dashboard
          </Button>
        </Paper>
      </Box>
    </Stack>
  );
}
