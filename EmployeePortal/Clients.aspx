<%@ Page Title="Clients" Language="VB"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="false"
    CodeBehind="Clients.aspx.vb"
    Inherits="EmployeePortal.Clients" %>

<asp:Content
    ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="clients-container">

        <h2>Clients</h2>

        <div class="client-grid">

            <asp:Repeater
    ID="rptClients"
    runat="server">

    <ItemTemplate>

        <asp:HyperLink
            ID="lnkClient"
            runat="server"
            NavigateUrl='<%# "ClientDetails.aspx?ClientID=" & Eval("ClientID") %>'
            CssClass="client-card">

            <div class="client-card-content">

                <img
    src='<%# ResolveUrl("~/Images/client_image.webp") %>'
    class="client-profile-image"
    alt="Client" />

                <div class="client-name">
                    <%# Eval("ClientName") %>
                </div>

                <div class="client-projects">
                    <%# Eval("ProjectCount") %>
                    Project<%# If(Convert.ToInt32(Eval("ProjectCount")) = 1, "", "s") %>
                </div>

            </div>

        </asp:HyperLink>

    </ItemTemplate>

</asp:Repeater>

        </div>

    </div>

<style>

    .clients-container {
        padding: 20px 0;
    }

    .clients-container h2 {
        margin-bottom: 25px;
    }

    .client-grid {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 20px;
    }

    .client-card {
        display: block;
        text-decoration: none;
        color: inherit;

        background: #ffffff;
        border: 1px solid #e1e1e1;
        border-radius: 10px;

        padding: 25px;

        min-height: 130px;

        box-shadow: 0 2px 6px rgba(0,0,0,0.08);

        transition:
            transform 0.2s ease,
            box-shadow 0.2s ease;
    }

    .client-card:hover {
        text-decoration: none;
        color: inherit;

        transform: translateY(-3px);

        box-shadow: 0 6px 16px rgba(0,0,0,0.12);
    }

    /* Profile picture */
    .client-profile-image {
        width: 70px;
        height: 70px;

        object-fit: cover;
        border-radius: 50%;

        display: block;

        margin: 10px auto 15px;
    }

    /* Client name */
    .client-name {
        text-align: center;

        font-size: 21px;
        font-weight: 600;

        margin-bottom: 20px;
    }

    /* Project count */
    .client-projects {
        text-align: left;

        color: #666;
        font-size: 15px;

        margin-top: 5px;
    }

    @media (max-width: 900px) {

        .client-grid {
            grid-template-columns: repeat(2, 1fr);
        }

    }

    @media (max-width: 600px) {

        .client-grid {
            grid-template-columns: 1fr;
        }

    }

</style>
</asp:Content>