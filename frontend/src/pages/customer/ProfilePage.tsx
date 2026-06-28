import {
  useEffect,
  useState,
} from "react";

import ProfileForm from "../../components/customer/ProfileForm";

import {
  getFarmer,
  requestProfileUpdate,
} from "../../services/farmerApi";

export default function ProfilePage() {

  const farmerId = "farmer-001";

  const [farmer, setFarmer] =
    useState<any>(null);

  useEffect(() => {

    async function load() {

      const data =
        await getFarmer(farmerId);

      setFarmer(data);

    }

    load();

  }, []);

  const handleChange = (
    e: any
  ) => {

    setFarmer({
      ...farmer,
      [e.target.name]:
        e.target.value,
    });

  };

  const handleSubmit = async () => {

    await requestProfileUpdate(farmer);

    alert(
      "Profile update request submitted"
    );

  };

  if (!farmer) {

    return <>Loading...</>;

  }

  return (

    <ProfileForm
      farmer={farmer}
      onChange={handleChange}
      onSubmit={handleSubmit}
    />

  );

}