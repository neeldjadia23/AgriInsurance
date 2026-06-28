import {
  Container,
  Typography,
} from "@mui/material";
import { Box,Stack } from "@mui/material";
import { useEffect, useState } from "react";

import { useNavigate } from "react-router-dom";

import PolicyCard from "../../components/customer/PolicyCard";

import { getPolicies } from "../../services/policyApi";

export default function PoliciesPage() {

  const navigate = useNavigate();

  const farmerId = "farmer-001";

  const [policies, setPolicies] = useState<any[]>([]);

  useEffect(() => {

    async function loadPolicies() {

      const data =
        await getPolicies(farmerId);

      setPolicies(data);

    }

    loadPolicies();

  }, []);

  return (

    <Container>

      {/* <Typography
        variant="h4"
        sx={{ mb: 3 }}
      >
        My Policies
      </Typography> */}
      <Box mb={4}>

    <Typography
        variant="h4"
        fontWeight="bold"
    >
        My Policies
    </Typography>

    <Typography
        color="text.secondary"
    >
        View your active insurance policies, coverage details and policy status.
    </Typography>

</Box>

      {/* {policies.map((policy) => (

        <PolicyCard

          key={policy.id}

          policy={policy}y

          onView={() =>
            navigate(
              `/customer/policies/${policy.id}`
            )
          }

        />

      ))} */}
      <Stack spacing={2}>

    {policies.map((policy) => (

        <PolicyCard
            key={policy.id}
            policy={policy}
            onView={() =>
                navigate(`/customer/policies/${policy.id}`)
            }
        />

    ))}

</Stack>

    </Container>

  );
}