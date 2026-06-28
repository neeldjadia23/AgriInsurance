import { customerApi } from "./customerApi";

export const getReports = async (
  farmerId: string
) => {

  const res = await customerApi.get(
    `/reports?farmerId=${farmerId}`
  );

  return res.data;
};

export const downloadReport = async (
  filePath: string
) => {

  window.open(
    `http://localhost:8004${filePath}`,
    "_blank"
  );

};