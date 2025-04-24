import React, { useEffect, useState } from "react";
import DataTable from "react-data-table-component";

const UserAccounts = () => {
  const [userAccounts, setUserAccounts] = useState([]);
  const [error, setError] = useState(null);

  useEffect(() => {
    const queryParams = new URLSearchParams(window.location.search);
    const projectTitle = queryParams.get("projectTitle");
    const projectCategory = queryParams.get("projectCategory");

    if (!projectTitle || !projectCategory) {
      console.log("Project details missing in URL");
      return;
    }

    const fetchData = async () => {
      try {
        console.log("Fetching data for projectTitle:", projectTitle, "projectCategory:", projectCategory);
    
         const externalRes = await fetch("https://gaurs.giksindia.com/o/c/projectcreationaddusers/?page=1&pageSize=100", {
          method: "GET",
          headers: {
            Authorization: "Basic " + btoa("admin@gaurs.giksindia.com:Giks@123"),
            "Content-Type": "application/json",
            Accept: "application/json",
          },
        });
        const externalUsersData = await externalRes.json();
        const externalUsers = externalUsersData.items || [];
        
        console.log("Parsed external users:", externalUsers);

        const filteredUsers = externalUsers.filter(
          (user) =>
            user.projectTitle === projectTitle &&
            user.projectCategory === projectCategory
        );

        console.log("Filtered users (matched with project):", filteredUsers);

        const liferayRes = await fetch("/o/headless-admin-user/v1.0/user-accounts?pageSize=1000", {
          method: "GET",
          headers: {
            Authorization: "Basic " + btoa("admin@gaurs.giksindia.com:Giks@123"),
            "Content-Type": "application/json",
            Accept: "application/json",
          },
        });
        const liferayData = await liferayRes.json();
        const liferayUsers = liferayData.items || [];
        
        console.log("Liferay Users:", liferayUsers);

        // Ensure filteredUsers is an array before calling map
        const merged = Array.isArray(filteredUsers)
          ? filteredUsers.map((externalUser) => {
              const match = liferayUsers.find(
                (lu) => lu.emailAddress.toLowerCase() === externalUser.email.toLowerCase()
              );

              const roles =
                match?.roleBriefs
                  ?.filter((role) => role.name !== "User")
                  .map((role) => role.name)
                  .join(", ") || "No roles assigned";
                  
	          const department = match?.customFields?.find(
	          (field) => field.name === "Department"
	           )?.customValue?.data || "N/A";

              return {
                name: externalUser.name,
                email: externalUser.email,
                role: roles,
                department: department,
                dateCreated: match?.dateCreated || null,
              };
            })
          : []; // If filteredUsers is not an array, return an empty array

        console.log("Merged Final Data:", merged);
        setUserAccounts(merged);
      } catch (err) {
        console.error("Error fetching data:", err);
        setError(err.message);
      }
    };

    fetchData();
  }, []);

  const columns = [
    {
      name: "S. No",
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
      selector: (row) => row.email,
      sortable: true,
    },
    {
      name: "Date Created",
      selector: (row) =>
        row.dateCreated
          ? new Date(row.dateCreated).toLocaleDateString("en-US", {
              year: "numeric",
              month: "short",
              day: "numeric",
            })
          : "N/A",
      sortable: true,
    },
    {
	  name: "Role",
	  cell: (row) => {
	    const roles = row.role
	      ?.split(",")
	      .map((r) => r.trim())
	      .filter((r) => r !== "Site Content Reviewer");
	
	    return roles?.length > 0 ? roles.join(", ") : "Gaur User";
	  },
	  sortable: false,
	},

    {
      name: "Department",
      selector: (row) => row.department,
      sortable: true,
    },
  ];

  if (error) return <p>Error: {error}</p>;

  return (
    <div className="user-accounts-container">
      <div
        className="header-container"
        style={{
          display: "flex",
          justifyContent: "space-between",
          alignItems: "center",
          marginBottom: "1rem",
        }}
      >
        <h4>Project Members</h4>
        <button className="commonButton btn">Add Member</button>
      </div>

      <DataTable
        columns={columns}
        data={userAccounts}
        pagination
        highlightOnHover
        striped
      />
    </div>
  );
};

export default UserAccounts;
