import { customerApi } from "./customerApi";

export const getFarmer = async (
  id: string
) => {

  const res = await customerApi.get(
    `/farmers/${id}`
  );

  return res.data;
};

export const requestProfileUpdate =
async (farmer: any) => {

  const res = await customerApi.post(
    "/farmers/profile-update",
    farmer
  );

  return res.data;
};