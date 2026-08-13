<%@ Page Title="Client Projects"
    Language="VB"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="false"
    CodeBehind="ClientDetails.aspx.vb"
    Inherits="EmployeePortal.ClientDetails" %>

<asp:Content
    ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="projects-container">

        <h2>
            <asp:Label
                ID="lblClientName"
                runat="server">
            </asp:Label>
        </h2>

        <p class="page-subtitle">
            Projects
        </p>

        <div class="project-grid">

            <asp:Repeater
                ID="rptProjects"
                runat="server">

                <ItemTemplate>

                    <asp:HyperLink
                        ID="lnkProject"
                        runat="server"
                        NavigateUrl='<%# "ProjectDetails.aspx?ProjectID=" & Eval("ProjectID") %>'
                        CssClass="project-card">

                        <div class="project-card-content">

                            <div class="project-icon">
                                📁
                            </div>

                            <div class="project-name">
                                <%# Eval("ProjectName") %>
                            </div>

                            <div class="project-teams">
                                <%# Eval("TeamCount") %>
                                Team<%# If(Convert.ToInt32(Eval("TeamCount")) = 1, "", "s") %>
                            </div>

                        </div>

                    </asp:HyperLink>

                </ItemTemplate>

            </asp:Repeater>

        </div>

    </div>


    <style>

        .projects-container {
            padding: 20px 0;
        }

        .projects-container h2 {
            margin-bottom: 5px;
        }

        .page-subtitle {
            color: #666;
            margin-bottom: 25px;
        }

        .project-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .project-card {
            display: block;
            text-decoration: none;
            color: inherit;

            background: #ffffff;

            border: 1px solid #e1e1e1;
            border-radius: 10px;

            padding: 25px;

            min-height: 160px;

            box-shadow: 0 2px 6px rgba(0,0,0,0.08);

            transition:
                transform 0.2s ease,
                box-shadow 0.2s ease;
        }

        .project-card:hover {
            text-decoration: none;
            color: inherit;

            transform: translateY(-3px);

            box-shadow: 0 6px 16px rgba(0,0,0,0.12);
        }

        .project-card-content {
            height: 100%;
        }

        .project-icon {
            text-align: center;

            font-size: 45px;

            margin-bottom: 15px;
        }

        .project-name {
            text-align: center;

            font-size: 21px;
            font-weight: 600;

            margin-bottom: 20px;
        }

        .project-teams {
            text-align: left;

            color: #666;
            font-size: 15px;
        }


        @media (max-width: 900px) {

            .project-grid {
                grid-template-columns: repeat(2, 1fr);
            }

        }


        @media (max-width: 600px) {

            .project-grid {
                grid-template-columns: 1fr;
            }

        }

    </style>

</asp:Content>