<%@ Page Title="Employees" Language="VB" MasterPageFile="~/Site.Master"
    AutoEventWireup="false" CodeBehind="Employees.aspx.vb"
    Inherits="EmployeePortal.Employees" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="container">

        <h2>Employees</h2>
        <div class="employee-search">

    <asp:TextBox
        ID="txtSearch"
        runat="server"
        CssClass="employee-search-input"
        placeholder="Search employees..." />

    <asp:Button
        ID="btnSearch"
        runat="server"
        Text="Search"
        CssClass="employee-search-button"
        OnClick="btnSearch_Click" />

    <asp:Button
        ID="btnClear"
        runat="server"
        Text="Clear"
        CssClass="employee-clear-button"
        OnClick="btnClear_Click" />

</div>
        <asp:GridView
            ID="gvEmployees"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="table table-striped"
            GridLines="None">

            <Columns>

                <asp:BoundField
                    DataField="EmployeeCode"
                    HeaderText="Employee Code" />

                <asp:TemplateField HeaderText="Employee Name">
                    <ItemTemplate>

                        <asp:LinkButton
                            ID="lnkEmployee"
                            runat="server"
                            Text='<%# Eval("EmployeeName") %>'
                            CommandArgument='<%# Eval("EmployeeID") %>'
                            OnCommand="Employee_Click"
                            CssClass="employee-link">
                        </asp:LinkButton>

                    </ItemTemplate>
                </asp:TemplateField>

                <asp:BoundField
                    DataField="DesignationName"
                    HeaderText="Designation" />

                <asp:BoundField
                    DataField="TeamName"
                    HeaderText="Team" />

                <asp:BoundField
                    DataField="ReportsTo"
                    HeaderText="Reports To" />

            </Columns>

        </asp:GridView>

    </div>


    <!-- Employee Profile Overlay -->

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

            <!-- Profile icon -->
            <div class="employee-profile-image">
                👤
            </div>

            <!-- Name -->
            <h2>
                <asp:Label
                    ID="lblEmployeeName"
                    runat="server">
                </asp:Label>
            </h2>

            <!-- Employee Code -->
            <div class="employee-code">
                <asp:Label
                    ID="lblEmployeeCode"
                    runat="server">
                </asp:Label>
            </div>

            <hr />

            <!-- Designation -->
            <div class="employee-detail">

                <strong>Designation</strong>

                <span>
                    <asp:Label
                        ID="lblDesignation"
                        runat="server">
                    </asp:Label>
                </span>

            </div>


            <!-- Team -->
            <div class="employee-detail">

                <strong>Team</strong>

                <span>
                    <asp:Label
                        ID="lblTeam"
                        runat="server">
                    </asp:Label>
                </span>

            </div>


            <!-- Reports To -->
            <div class="employee-detail">

                <strong>Reports To</strong>

                <span>
                    <asp:Label
                        ID="lblManager"
                        runat="server">
                    </asp:Label>
                </span>

            </div>


            <!-- Project -->
            <div class="employee-detail">

                <strong>Project</strong>

                <span>
                    <asp:Label
                        ID="lblProject"
                        runat="server">
                    </asp:Label>
                </span>

            </div>


            <!-- Client -->
            <div class="employee-detail">

                <strong>Client</strong>

                <span>
                    <asp:Label
                        ID="lblClient"
                        runat="server">
                    </asp:Label>
                </span>

            </div>

        </div>

    </div>

</div>



    <!-- CSS -->

    <style>

       /* =========================
   EMPLOYEE PROFILE OVERLAY
   ========================= */

/* =========================
   EMPLOYEE MODAL
   ========================= */

.employee-modal {

    display: none;

    position: fixed;

    inset: 0;

    z-index: 9999;

    background: rgba(0, 0, 0, 0.55);

    align-items: center;

    justify-content: center;

    padding: 30px;
}


/* Modal box */

.employee-modal-content {

    position: relative;

    width: 560px;

    max-width: 90%;

    background: #ffffff;

    border-radius: 14px;

    padding: 38px 40px;

    box-shadow: 0 15px 45px rgba(0,0,0,0.25);
}


/* Close */

.employee-modal-close {

    position: absolute;

    top: 18px;

    right: 22px;

    border: none;

    background: none;

    font-size: 28px;

    color: #555;

    cursor: pointer;

    line-height: 1;
}

.employee-modal-close:hover {

    color: #000;
}


/* =========================
   PROFILE HEADER
   ========================= */

.employee-profile {

    text-align: center;
}


/* Profile icon */

.employee-profile-image {

    width: 72px;

    height: 72px;

    margin: 0 auto 15px;

    border-radius: 50%;

    background: #f1f1f1;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 34px;
}


/* Name */

.employee-profile h2 {

    margin: 0;

    font-size: 32px;

    font-weight: 600;

    color: #292d32;
}


/* Employee code */

.employee-code {

    margin-top: 4px;

    color: #777;

    font-size: 15px;
}


/* Divider */

.employee-profile hr {

    border: none;

    border-top: 1px solid #d5d5d5;

    margin: 25px 0 10px;
}


/* =========================
   DETAILS
   ========================= */

.employee-detail {

    display: flex;

    justify-content: space-between;

    align-items: center;

    padding: 15px 0;

    border-bottom: 1px solid #eeeeee;

    font-size: 16px;
}


.employee-detail strong {

    font-weight: 600;

    color: #30343a;

    min-width: 120px;

    text-align: left;
}


.employee-detail span {

    color: #444;

    text-align: right;

    flex: 1;
}


/* Mobile */

@media (max-width: 600px) {

    .employee-modal-content {

        width: 90%;

        padding: 30px 25px;
    }

    .employee-profile h2 {

        font-size: 27px;
    }

    .employee-detail {

        font-size: 15px;
    }

}
/* Manager clickable link */

.manager-link {

    color: #333;

    text-decoration: none;

    cursor: pointer;

    transition: color 0.2s ease;
}


.manager-link:hover {

    color: #0066cc;

    text-decoration: underline;
}

.employee-search {
    display: flex;
    gap: 10px;
    margin-bottom: 20px;
    align-items: center;
}

.employee-search-input {
    width: 350px;
    padding: 10px 14px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 15px;
    outline: none;
}

.employee-search-input:focus {
    border-color: #777;
}

.employee-search-button,
.employee-clear-button {
    padding: 10px 18px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-size: 14px;
}

.employee-search-button {
    background: #333;
    color: white;
}

.employee-clear-button {
    background: #eee;
    color: #333;
}

.employee-search-button:hover {
    background: #222;
}

.employee-clear-button:hover {
    background: #ddd;
}

    </style>


    <!-- JavaScript -->

    <script>

        function showEmployeeModal() {
            document.getElementById("employeeModal").style.display = "flex";
        }

        function closeEmployeeModal() {
            document.getElementById("employeeModal").style.display = "none";
        }

        window.addEventListener("click", function (event) {

            var modal = document.getElementById("employeeModal");

            if (event.target === modal) {
                closeEmployeeModal();
            }

        });

    </script>

</asp:Content>