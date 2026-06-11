import { Outlet, useNavigate } from 'react-router-dom';
import { AppBar, Box, Button, Container, Stack, Toolbar, Typography } from '@mui/material';
import LogoutOutlinedIcon from '@mui/icons-material/LogoutOutlined';
import DashboardOutlinedIcon from '@mui/icons-material/DashboardOutlined';
import { authService } from '../../services/authService';
import { useAuth } from '../../hooks/useAuth';

export function Layout() {
  const navigate = useNavigate();
  const { logoutLocal } = useAuth();

  async function handleLogout() {
    try {
      await authService.logout();
    } finally {
      logoutLocal();
      navigate('/login', { replace: true });
    }
  }

  return (
    <Box className="app-shell">
      <AppBar position="sticky" elevation={0} color="inherit">
        <Toolbar>
          <Stack direction="row" spacing={1.25} alignItems="center" sx={{ flexGrow: 1 }}>
            <DashboardOutlinedIcon color="primary" />
            <Typography variant="h6" component="div">
              AgriSompo
            </Typography>
          </Stack>
          <Button color="inherit" endIcon={<LogoutOutlinedIcon />} onClick={handleLogout}>
            Logout
          </Button>
        </Toolbar>
      </AppBar>
      <Container maxWidth="lg" sx={{ py: 4 }}>
        <Outlet />
      </Container>
    </Box>
  );
}
