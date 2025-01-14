import React, { useEffect, useState } from "react";
import DataTable from "react-data-table-component";

const UserAccounts = () => {
  const [userAccounts, setUserAccounts] = useState([]);
  const [error, setError] = useState(null);

  useEffect(() => {
    const fetchData = async () => {
      const url = "/o/headless-admin-user/v1.0/user-accounts";

      try {
        const response = await fetch(url, {
          method: "GET",
          headers: {
            Authorization: "Basic " + btoa("admin@gaurs.giksindia.com:Giks@123"), // Replace with your credentials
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

  // Define columns for the DataTable
  const columns = [
    {
      name: 'S. No',
      selector: (row, index) => index + 1,
      sortable: true,
    },
    {
      name: "Name",
      selector: (row) => row.name,
      sortable: true,
    },
    {
      name: "Email",
      selector: (row) => row.emailAddress,
      sortable: true,
    },
    {
      name: "Date Created",
      selector: (row) => new Date(row.dateCreated).toLocaleDateString("en-US", {
        year: "numeric",
        month: "short",
        day: "numeric",
      }),
      sortable: true,
    },
    {
      name: "Role",
      cell: (row) => {
        if (row.roleBriefs && row.roleBriefs.length > 0) {
          // Filter out "User" and join role names with commas
          const roles = row.roleBriefs
            .filter((role) => role.name !== "User")
            .map((role) => role.name)
            .join(", ");
          return roles || "No roles assigned"; // Return "No roles assigned" if no valid roles
        }
        return "No roles assigned"; // Default message if roleBriefs is empty or undefined
      },
      sortable: false,
    },
    {
      name: "Department",
      cell: (row) => row.department || "N/A", // Replace "N/A" with hardcoded values if needed
      sortable: true,
    }
  ];

  if (error) return <p>Error: {error}</p>;

  return (
    <div className="user-accounts-container">
  <div className="header-container" style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: "1rem" }}>
    <h4>Project Members</h4>
    <button className="commonButton btn">Add Member</button>
  </div>
  <DataTable
    columns={columns}
    data={userAccounts.map((user) => ({
      ...user,
      department: "Planning", // Replace "Planning" with any hardcoded value or logic for assigning departments
    }))}
    pagination
    highlightOnHover
    striped
  />
</div>

  );
};

export default UserAccounts;
