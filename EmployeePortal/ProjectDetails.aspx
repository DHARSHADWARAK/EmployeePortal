<%@ Page Title="Project Teams"
    Language="VB"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="false"
    CodeBehind="ProjectDetails.aspx.vb"
    Inherits="EmployeePortal.ProjectDetails" %>

<asp:Content
    ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="teams-container">

        <h2>
            <asp:Label
                ID="lblProjectName"
                runat="server">
            </asp:Label>
        </h2>

        <p class="page-subtitle">
            Teams
        </p>


        <!-- ========================= -->
        <!-- TEAM CARDS -->
        <!-- ========================= -->

        <div class="team-grid">

            <asp:Repeater
                ID="rptTeams"
                runat="server">

                <ItemTemplate>

                    <asp:LinkButton
                        ID="lnkTeam"
                        runat="server"
                        CssClass="team-card"
                        CommandArgument='<%# Eval("TeamID") %>'
                        OnCommand="Team_Click">

                        <div class="team-card-content">

                            <div class="team-icon">
                                👥
                            </div>

                            <div class="team-name">
                                <%# Eval("TeamName") %>
                            </div>

                            <div class="team-members">

                                <%# Eval("EmployeeCount") %>

                                Employee<%#
                                    If(
                                        Convert.ToInt32(Eval("EmployeeCount")) = 1,
                                        "",
                                        "s"
                                    )
                                %>

                            </div>

                        </div>

                    </asp:LinkButton>

                </ItemTemplate>

            </asp:Repeater>

        </div>


        <!-- ========================= -->
        <!-- TEAM ORGANIZATION OVERLAY -->
        <!-- ========================= -->

        <div
            id="teamModal"
            class="team-modal">

            <div class="team-modal-content">

                <button
                    type="button"
                    class="team-modal-close"
                    onclick="closeTeamModal()">

                    ×

                </button>


                <h2>

                    <asp:Label
                        ID="lblOverlayTeamName"
                        runat="server">
                    </asp:Label>

                </h2>


                <div class="organization-chart">

                    <asp:Literal
                        ID="litOrganizationChart"
                        runat="server">
                    </asp:Literal>

                </div>

            </div>

        </div>

    </div>

    <!-- Employee Profile Overlay -->

<div id="employeeModal" class="employee-modal">

    <div class="employee-modal-content">

        <button
            type="button"
            class="employee-modal-close"
            onclick="closeEmployeeModal()">

            ×

        </button>

        <div class="employee-profile">

            <div class="employee-profile-image">
                👤
            </div>

            <h2>
                <asp:Label
                    ID="lblEmployeeName"
                    runat="server">
                </asp:Label>
            </h2>

            <div class="employee-code">

                <asp:Label
                    ID="lblEmployeeCode"
                    runat="server">
                </asp:Label>

            </div>

            <hr />

            <div class="employee-detail">

                <strong>Designation</strong>

                <asp:Label
                    ID="lblEmployeeDesignation"
                    runat="server">
                </asp:Label>

            </div>

            <div class="employee-detail">

                <strong>Team</strong>

                <asp:Label
                    ID="lblEmployeeTeam"
                    runat="server">
                </asp:Label>

            </div>

            <div class="employee-detail">

                <strong>Reports To</strong>

                <asp:Label
                    ID="lblEmployeeManager"
                    runat="server">
                </asp:Label>

            </div>

            <div class="employee-detail">

                <strong>Project</strong>

                <asp:Label
                    ID="lblEmployeeProject"
                    runat="server">
                </asp:Label>

            </div>

            <div class="employee-detail">

                <strong>Client</strong>

                <asp:Label
                    ID="lblEmployeeClient"
                    runat="server">
                </asp:Label>

            </div>

        </div>

    </div>

</div>


    <!-- ========================= -->
    <!-- CSS -->
    <!-- ========================= -->

    <style>

        /* =========================
           PAGE
           ========================= */
        /* =========================
   EMPLOYEE MODAL
   ========================= */

.employee-modal {

    display: none;

    position: fixed;

    z-index: 10000;

    inset: 0;

    background: rgba(0, 0, 0, 0.55);

    align-items: center;

    justify-content: center;

    padding: 30px;
}


.employee-modal-content {

    position: relative;

    background: white;

    width: 90%;

    max-width: 500px;

    padding: 35px;

    border-radius: 12px;

    box-shadow:
        0 10px 40px
        rgba(0, 0, 0, 0.25);
}


.employee-modal-close {

    position: absolute;

    right: 18px;

    top: 12px;

    border: none;

    background: none;

    font-size: 30px;

    cursor: pointer;

    color: #555;
}


.employee-modal-close:hover {

    color: #000;
}


.employee-profile {

    text-align: center;
}


.employee-profile-image {

    width: 80px;

    height: 80px;

    border-radius: 50%;

    margin: 0 auto 15px;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 40px;

    background: #f2f2f2;
}


.employee-profile h2 {

    margin-bottom: 5px;
}


.employee-code {

    color: #777;

    font-size: 14px;

    margin-bottom: 25px;
}


.employee-detail {

    display: flex;

    justify-content: space-between;

    text-align: left;

    padding: 12px 0;

    border-bottom: 1px solid #eee;
}


.employee-detail strong {

    color: #555;
}


.employee-detail span {

    color: #222;

    text-align: right;
}
        .teams-container {
            padding: 20px 0;
        }

        .teams-container h2 {
            margin-bottom: 5px;
        }

        .page-subtitle {
            color: #666;
            margin-bottom: 25px;
        }


        /* =========================
           TEAM GRID
           ========================= */

        .team-grid {
            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 20px;
        }


        /* =========================
           TEAM CARD
           ========================= */

        .team-card {
            display: block;

            text-decoration: none;
            color: inherit;

            background: #ffffff;

            border: 1px solid #e1e1e1;

            border-radius: 10px;

            padding: 25px;

            min-height: 160px;

            box-shadow:
                0 2px 6px rgba(0, 0, 0, 0.08);

            transition:
                transform 0.2s ease,
                box-shadow 0.2s ease;

            text-align: left;
        }

        .team-card:hover {
            text-decoration: none;

            color: inherit;

            transform: translateY(-3px);

            box-shadow:
                0 6px 16px rgba(0, 0, 0, 0.12);
        }


        /* =========================
           TEAM ICON
           ========================= */

        .team-icon {
            text-align: center;

            font-size: 42px;

            margin-bottom: 15px;
        }


        /* =========================
           TEAM NAME
           ========================= */

        .team-name {
            text-align: center;

            font-size: 21px;

            font-weight: 600;

            margin-bottom: 20px;
        }


        /* =========================
           EMPLOYEE COUNT
           ========================= */

        .team-members {
            text-align: left;

            color: #666;

            font-size: 15px;
        }


        /* =========================
           TEAM MODAL
           ========================= */

        .team-modal {

            display: none;

            position: fixed;

            z-index: 9999;

            inset: 0;

            background:
                rgba(0, 0, 0, 0.55);

            align-items: center;

            justify-content: center;

            padding: 30px;
        }


        /* =========================
           MODAL CONTENT
           ========================= */

        .team-modal-content {

            position: relative;

            background: white;

            width: 90%;

            max-width: 1100px;

            max-height: 85vh;

            overflow: auto;

            padding: 35px;

            border-radius: 12px;

            box-shadow:
                0 10px 40px
                rgba(0, 0, 0, 0.25);
        }


        /* =========================
           MODAL TITLE
           ========================= */

        .team-modal-content h2 {

            text-align: center;

            margin-bottom: 35px;
        }


        /* =========================
           CLOSE BUTTON
           ========================= */

        .team-modal-close {

            position: absolute;

            right: 18px;

            top: 12px;

            border: none;

            background: none;

            font-size: 30px;

            cursor: pointer;

            color: #555;
        }

        .team-modal-close:hover {

            color: #000;
        }


        /* =========================
           ORGANIZATION CHART
           ========================= */

        .organization-chart {

            width: 100%;

            overflow-x: auto;

            padding:
                20px
                10px
                40px;
        }


        /* Each designation level */

        .org-level {

            display: flex;

            justify-content: center;

            align-items: flex-start;

            gap: 30px;

            margin-bottom: 55px;

            position: relative;
        }


        /* =========================
           EMPLOYEE
           ========================= */

        .org-person {

            min-width: 150px;

            text-align: center;

            position: relative;
        }


        /* Employee name */

        .org-name {

            font-size: 16px;

            font-weight: 600;

            margin-bottom: 5px;
        }


        /* Designation */

        .org-designation {

            font-size: 13px;

            color: #666;
        }


        /* =========================
           EMPLOYEE CLICK
           ========================= */

        .org-employee {

            display: block;

            text-decoration: none;

            color: inherit;

            padding: 8px 12px;

            border-radius: 8px;

            transition:
                background 0.2s ease,
                transform 0.2s ease;
        }

        .org-employee:hover {

            text-decoration: none;

            color: inherit;

            background: #f5f5f5;

            transform: translateY(-2px);

            cursor: pointer;
        }


        /* =========================
           CONNECTOR
           ========================= */

        .org-person::after {

            content: "";

            position: absolute;

            left: 50%;

            bottom: -30px;

            width: 1px;

            height: 25px;

            background: #bbb;
        }


        /* Don't show connector
           on final level */

        .org-level:last-child {

            margin-bottom: 0;
        }

        .org-level:last-child
        .org-person::after {

            display: none;
        }


        /* =========================
           RESPONSIVE
           ========================= */

        @media (max-width: 900px) {

            .team-grid {

                grid-template-columns:
                    repeat(2, 1fr);
            }

        }


        @media (max-width: 600px) {

            .team-grid {

                grid-template-columns: 1fr;
            }

        }

    </style>


    <!-- ========================= -->
    <!-- JAVASCRIPT -->
    <!-- ========================= -->

    <script>

        function showTeamModal() {

            var modal =
                document.getElementById("teamModal");

            if (modal) {

                modal.style.display = "flex";

            }

        }


        function closeTeamModal() {

            var modal =
                document.getElementById("teamModal");

            if (modal) {

                modal.style.display = "none";

            }

        }


        /* Close when clicking
           outside the modal */

        window.addEventListener("click", function (event) {

            var modal =
                document.getElementById("teamModal");

            if (
                modal &&
                event.target === modal
            ) {

                closeTeamModal();

            }

        });


        /* Close with ESC */

        document.addEventListener(
            "keydown",
            function (event) {

                if (event.key === "Escape") {

                    closeTeamModal();

                }

            }
        );



function closeEmployeeModal() {

    document.getElementById("employeeModal").style.display = "none";

}
function showEmployeeModal(
    employeeID,
    employeeName,
    employeeCode,
    designation,
    teamName,
    projectName,
    clientName,
    managerID,
    managerName,
    managerCode,
    managerDesignation,
    managerTeam,
    managerProject,
            managerClient
        ) {

            document.getElementById(
        "<%= lblEmployeeName.ClientID %>"
    ).innerText = employeeName;


    document.getElementById(
        "<%= lblEmployeeCode.ClientID %>"
    ).innerText = employeeCode;


    document.getElementById(
        "<%= lblEmployeeDesignation.ClientID %>"
    ).innerText = designation;


    document.getElementById(
        "<%= lblEmployeeTeam.ClientID %>"
    ).innerText = teamName;


    document.getElementById(
        "<%= lblEmployeeProject.ClientID %>"
    ).innerText = projectName;


    document.getElementById(
        "<%= lblEmployeeClient.ClientID %>"
    ).innerText = clientName;


    /*
       Reports To
    */

    var managerContainer =
        document.getElementById(
        "<%= lblEmployeeManager.ClientID %>"
    );

    if (managerName && managerName !== "") {

        managerContainer.innerHTML =
            "<a href='javascript:void(0);' " +
            "class='manager-link' " +
            "onclick=\"showEmployeeModal(" +

        managerID + "," +

            "'" + escapeJavaScript(managerName) + "'," +
            "'" + escapeJavaScript(managerCode) + "'," +
            "'" + escapeJavaScript(managerDesignation) + "'," +
            "'" + escapeJavaScript(managerTeam) + "'," +
            "'" + escapeJavaScript(managerProject) + "'," +
            "'" + escapeJavaScript(managerClient) + "'," +

            "'','','','','',''" +

            ");\">" +

            escapeHtml(managerName) +

            "</a>";

    }
    else {

        managerContainer.innerText =
            "Top Level";

    }


    document.getElementById(
        "employeeModal"
    ).style.display = "flex";
}
function escapeJavaScript(value) {
    return String(value)
        .replace(/\\/g, "\\\\")
        .replace(/'/g, "\\'")
        .replace(/"/g, '\\"')
        .replace(/\r/g, "\\r")
        .replace(/\n/g, "\\n");
}

function escapeHtml(value) {
    var div = document.createElement("div");
    div.textContent = value;
            return div.innerHTML;
        }
    </script>

</asp:Content>