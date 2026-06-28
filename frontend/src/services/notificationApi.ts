import { customerApi } from "./customerApi";

export const getNotifications = async (
  farmerId: string
) => {

  const res = await customerApi.get(
    `/notifications?farmerId=${farmerId}`
  );

  return res.data;
};

export const markNotificationRead = async (
  id: string
) => {

  const res = await customerApi.put(
    `/notifications/${id}/read`
  );

  return res.data;
};

export const getUnreadCount = async (
  farmerId: string
) => {

  const res = await customerApi.get(
    `/notifications/unread-count?farmerId=${farmerId}`
  );

  return res.data.count;
};
export const getUnreadNotificationCount = async (
    farmerId: string
) => {

    const res = await customerApi.get(
        `/notifications/unread-count?farmerId=${farmerId}`
    );

    return res.data;
};