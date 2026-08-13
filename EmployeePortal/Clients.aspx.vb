Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Class Clients
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(
        sender As Object,
        e As EventArgs
    ) Handles Me.Load

        If Not IsPostBack Then
            LoadClients()
        End If

    End Sub

    Private Sub LoadClients()

        Dim connectionString As String =
            ConfigurationManager.ConnectionStrings(
                "EmployeePortalDB"
            ).ConnectionString

        Dim query As String = "
    SELECT
        c.ClientID,
        c.ClientName,
        COUNT(p.ProjectID) AS ProjectCount

    FROM Clients c

    LEFT JOIN Projects p
        ON c.ClientID = p.ClientID
        AND p.IsActive = 1

    WHERE c.IsActive = 1

    GROUP BY
        c.ClientID,
        c.ClientName

    ORDER BY c.ClientName
"

        Using connection As New SqlConnection(connectionString)

            Using command As New SqlCommand(
                query,
                connection
            )

                Using adapter As New SqlDataAdapter(command)

                    Dim table As New DataTable()

                    adapter.Fill(table)

                    rptClients.DataSource = table
                    rptClients.DataBind()

                End Using

            End Using

        End Using

    End Sub

End Class