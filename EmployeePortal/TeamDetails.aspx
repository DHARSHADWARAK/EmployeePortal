<%@ Page Title="Team Details"
    Language="VB"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="false"
    CodeBehind="TeamDetails.aspx.vb"
    Inherits="EmployeePortal.TeamDetails" %>

<asp:Content
    ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="team-details-container">

        <h2>
            <asp:Label
                ID="lblTeamName"
                runat="server">
            </asp:Label>
        </h2>

        <p class="page-subtitle">
            Employees
        </p>


        <div class="employee-grid">

            <asp:Repeater
                ID="rptEmployees"
                runat="server">

                <ItemTemplate>

                    <div class="employee-card">

                        <img
                            src='<%# ResolveUrl("~/Images/emp_image.png") %>'
                            class="employee-profile-image"
                            alt="Employee" />

                        <div class="employee-name">
                            <%# Eval("EmployeeName") %>
                        </div>

                        <div class="employee-designation">
                            <%# Eval("DesignationName") %>
                        </div>

                    </div>

                </ItemTemplate>

            </asp:Repeater>

        </div>

    </div>


    <style>

        .team-details-container {
            padding: 20px 0;
        }

        .team-details-container h2 {
            margin-bottom: 5px;
        }

        .page-subtitle {
            color: #666;
            margin-bottom: 25px;
        }


        .employee-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }


        .employee-card {
            background: #ffffff;

            border: 1px solid #e1e1e1;
            border-radius: 10px;

            padding: 25px;

            min-height: 180px;

            box-shadow: 0 2px 6px rgba(0,0,0,0.08);

            transition:
                transform 0.2s ease,
                box-shadow 0.2s ease;
        }


        .employee-card:hover {
            transform: translateY(-3px);

            box-shadow: 0 6px 16px rgba(0,0,0,0.12);
        }


        .employee-profile-image {
            width: 70px;
            height: 70px;

            object-fit: cover;

            border-radius: 50%;

            display: block;

            margin: 5px auto 15px;
        }


        .employee-name {
            text-align: center;

            font-size: 20px;
            font-weight: 600;

            margin-bottom: 8px;
        }


        .employee-designation {
            text-align: center;

            color: #666;

            font-size: 15px;
        }


        @media (max-width: 900px) {

            .employee-grid {
                grid-template-columns: repeat(2, 1fr);
            }

        }


        @media (max-width: 600px) {

            .employee-grid {
                grid-template-columns: 1fr;
            }

        }

    </style>

</asp:Content>