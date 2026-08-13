<%@ Page Title="Dashboard"
    Language="VB"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="false"
    CodeBehind="Default.aspx.vb"
    Inherits="EmployeePortal._Default" %>

<asp:Content
    ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="dashboard-container">

        <!-- ========================= -->
        <!-- HEADER -->
        <!-- ========================= -->

        <div class="dashboard-header">

            <h1>Dashboard</h1>

            <p>
                Employee Portal overview
            </p>

        </div>


        <!-- ========================= -->
        <!-- STATISTICS -->
        <!-- ========================= -->

        <div class="stats-grid">


            <!-- Employees -->

            <a href="Employees.aspx"
               class="stat-card">

                <div class="stat-icon">
                    👤
                </div>

                <div class="stat-info">

                    <div class="stat-number">
                        <asp:Label
                            ID="lblEmployeeCount"
                            runat="server">
                        </asp:Label>
                    </div>

                    <div class="stat-label">
                        Employees
                    </div>

                </div>

            </a>


            <!-- Clients -->

            <a href="Clients.aspx"
               class="stat-card">

                <div class="stat-icon">
                    🏢
                </div>

                <div class="stat-info">

                    <div class="stat-number">
                        <asp:Label
                            ID="lblClientCount"
                            runat="server">
                        </asp:Label>
                    </div>

                    <div class="stat-label">
                        Clients
                    </div>

                </div>

            </a>


            <!-- Projects -->

            <div class="stat-card">

                <div class="stat-icon">
                    📁
                </div>

                <div class="stat-info">

                    <div class="stat-number">
                        <asp:Label
                            ID="lblProjectCount"
                            runat="server">
                        </asp:Label>
                    </div>

                    <div class="stat-label">
                        Projects
                    </div>

                </div>

            </div>


            <!-- Teams -->

            <div class="stat-card">

                <div class="stat-icon">
                    👥
                </div>

                <div class="stat-info">

                    <div class="stat-number">
                        <asp:Label
                            ID="lblTeamCount"
                            runat="server">
                        </asp:Label>
                    </div>

                    <div class="stat-label">
                        Teams
                    </div>

                </div>

            </div>

        </div>


        <!-- ========================= -->
        <!-- QUICK ACCESS -->
        <!-- ========================= -->

        <h2 class="section-title">
            Quick Access
        </h2>


        <div class="quick-grid">


            <a href="Employees.aspx"
               class="quick-card">

                <div class="quick-icon">
                    👤
                </div>

                <div>

                    <h3>
                        Employees
                    </h3>

                    <p>
                        View employee profiles and organization structure.
                    </p>

                </div>

            </a>


            <a href="Clients.aspx"
               class="quick-card">

                <div class="quick-icon">
                    🏢
                </div>

                <div>

                    <h3>
                        Clients
                    </h3>

                    <p>
                        View clients, projects and their teams.
                    </p>

                </div>

            </a>


        </div>


        <!-- ========================= -->
        <!-- CLIENT OVERVIEW -->
        <!-- ========================= -->

        <h2 class="section-title">
            Clients Overview
        </h2>


        <div class="client-overview-grid">

            <asp:Repeater
                ID="rptClients"
                runat="server">

                <ItemTemplate>

                    <a
                        href='<%# "ClientDetails.aspx?ClientID=" & Eval("ClientID") %>'
                        class="dashboard-client-card">

                        <div class="dashboard-client-name">

                            <%# Eval("ClientName") %>

                        </div>

                        <div class="dashboard-client-projects">

                            <%# Eval("ProjectCount") %>

                            Project<%#
                                If(
                                    Convert.ToInt32(
                                        Eval("ProjectCount")
                                    ) = 1,
                                    "",
                                    "s"
                                )
                            %>

                        </div>

                    </a>

                </ItemTemplate>

            </asp:Repeater>

        </div>

    </div>


    <!-- ========================= -->
    <!-- CSS -->
    <!-- ========================= -->

    <style>

        .dashboard-container {
            padding: 30px 0;
        }


        /* HEADER */

        .dashboard-header {
            margin-bottom: 30px;
        }

        .dashboard-header h1 {
            margin-bottom: 5px;
            font-size: 32px;
        }

        .dashboard-header p {
            color: #666;
            margin: 0;
        }


        /* =========================
           STATISTICS
           ========================= */

        .stats-grid {
            display: grid;

            grid-template-columns:
                repeat(4, 1fr);

            gap: 20px;

            margin-bottom: 40px;
        }


        .stat-card {
            display: flex;

            align-items: center;

            gap: 20px;

            padding: 25px;

            background: #fff;

            border: 1px solid #e1e1e1;

            border-radius: 10px;

            text-decoration: none;

            color: inherit;

            box-shadow:
                0 2px 6px rgba(0,0,0,0.08);

            transition:
                transform 0.2s ease,
                box-shadow 0.2s ease;
        }


        .stat-card:hover {
            text-decoration: none;

            color: inherit;

            transform:
                translateY(-3px);

            box-shadow:
                0 6px 16px rgba(0,0,0,0.12);
        }


        .stat-icon {
            font-size: 36px;
        }


        .stat-number {
            font-size: 28px;

            font-weight: 600;
        }


        .stat-label {
            color: #666;

            font-size: 14px;

            margin-top: 3px;
        }


        /* =========================
           SECTION
           ========================= */

        .section-title {
            font-size: 22px;

            margin-top: 35px;

            margin-bottom: 20px;
        }


        /* =========================
           QUICK ACCESS
           ========================= */

        .quick-grid {
            display: grid;

            grid-template-columns:
                repeat(2, 1fr);

            gap: 20px;
        }


        .quick-card {
            display: flex;

            align-items: center;

            gap: 20px;

            padding: 25px;

            background: white;

            border: 1px solid #e1e1e1;

            border-radius: 10px;

            text-decoration: none;

            color: inherit;

            box-shadow:
                0 2px 6px rgba(0,0,0,0.08);

            transition:
                transform 0.2s ease,
                box-shadow 0.2s ease;
        }


        .quick-card:hover {
            text-decoration: none;

            color: inherit;

            transform:
                translateY(-3px);

            box-shadow:
                0 6px 16px rgba(0,0,0,0.12);
        }


        .quick-icon {
            font-size: 38px;
        }


        .quick-card h3 {
            margin: 0 0 5px 0;
        }


        .quick-card p {
            margin: 0;

            color: #666;
        }


        /* =========================
           CLIENT OVERVIEW
           ========================= */

        .client-overview-grid {
            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 20px;

            margin-bottom: 30px;
        }


        .dashboard-client-card {
            display: block;

            padding: 22px;

            background: white;

            border: 1px solid #e1e1e1;

            border-radius: 10px;

            text-decoration: none;

            color: inherit;

            box-shadow:
                0 2px 6px rgba(0,0,0,0.08);

            transition:
                transform 0.2s ease,
                box-shadow 0.2s ease;
        }


        .dashboard-client-card:hover {
            text-decoration: none;

            color: inherit;

            transform:
                translateY(-3px);

            box-shadow:
                0 6px 16px rgba(0,0,0,0.12);
        }


        .dashboard-client-name {
            font-size: 18px;

            font-weight: 600;

            margin-bottom: 10px;
        }


        .dashboard-client-projects {
            color: #666;

            font-size: 14px;
        }


        /* =========================
           RESPONSIVE
           ========================= */

        @media (max-width: 900px) {

            .stats-grid {
                grid-template-columns:
                    repeat(2, 1fr);
            }

            .client-overview-grid {
                grid-template-columns:
                    repeat(2, 1fr);
            }

        }


        @media (max-width: 600px) {

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .quick-grid {
                grid-template-columns: 1fr;
            }

            .client-overview-grid {
                grid-template-columns: 1fr;
            }

        }

    </style>

</asp:Content>