import React, { useEffect, useState } from "react";

const UserAccounts = () => {
  const [userAccounts, setUserAccounts] = useState([]);
  const [selectedUserId, setSelectedUserId] = useState(null);
  const [error, setError] = useState(null);

  useEffect(() => {
    const fetchData = async () => {
      const url = "/o/headless-admin-user/v1.0/user-accounts";

      try {
        const response = await fetch(url, {
          method: "GET",
          headers: {
            Authorization: "Basic " + btoa("admin@gaurs.giksindia.com:Giks@2024"), // Replace with your credentials
            "Content-Type": "application/json",
            Accept: "application/json",
          },
        });

        if (!response.ok) {
          throw new Error(`HTTP error! status: ${response.status}`);
        }

        const data = await response.json();
        setUserAccounts(data.items || []);
      } catch (err) {
        setError(err.message);
      }
    };

    fetchData();
  }, []);

  const handleUserSelect = (e) => {
    setSelectedUserId(e.target.value); // Capture the selected user ID
  };

  const selectedUser = userAccounts.find(
    (user) => user.id.toString() === selectedUserId
  ); // Match ID as a string

  if (error) return <p>Error: {error}</p>;

  return (
    <div className="user-accounts-container">
      <h1 className="user-accounts-title">Select a User</h1>

      <div className="dropdown-container">
        <select
          id="userDropdown"
          className="user-dropdown"
          onChange={handleUserSelect}
          defaultValue=""
        >
          <option value="" disabled>
            Choose a user
          </option>
          {userAccounts.map((user) => (
            <option key={user.id} value={user.id}>
              {user.name}
            </option>
          ))}
        </select>
      </div>

      {selectedUser && (
        <div className="selected-user-info">
          <h2 className="selected-user-title">Selected User Details</h2>
          <p className="user-email">Email: {selectedUser.emailAddress}</p>
        </div>
      )}
      <div className="add-user-button-container">
        <button className="commonButton mt-3">Add User</button>
      </div>
    </div>
  );
};

export default UserAccounts;
