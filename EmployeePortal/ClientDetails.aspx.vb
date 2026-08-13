Imports System.Data.SqlClient
Imports System.Configuration

Public Class ClientDetails
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(
        sender As Object,
        e As EventArgs
    ) Handles Me.Load

        If Not IsPostBack Then

            Dim clientID As Integer

            If Integer.TryParse(
                Request.QueryString("ClientID"),
                clientID
            ) Then

                LoadClient(clientID)
                LoadProjects(clientID)

            End If

        End If

    End Sub


    Private Sub LoadClient(clientID As Integer)

        Dim connectionString As String =
            ConfigurationManager.ConnectionStrings(
                "EmployeePortalDB"
            ).ConnectionString

        Dim query As String = "
            SELECT ClientName
            FROM Clients
            WHERE ClientID = @ClientID
        "

        Using connection As New SqlConnection(connectionString)

            Using command As New SqlCommand(
                query,
                connection
            )

                command.Parameters.AddWithValue(
                    "@ClientID",
                    clientID
                )

                connection.Open()

                Dim result As Object =
                    command.ExecuteScalar()

                If result IsNot Nothing Then

                    lblClientName.Text =
                        result.ToString() & " Projects"

                End If

            End Using

        End Using

    End Sub


    Private Sub LoadProjects(clientID As Integer)

        Dim connectionString As String =
            ConfigurationManager.ConnectionStrings(
                "EmployeePortalDB"
            ).ConnectionString

        Dim query As String = "
            SELECT
                p.ProjectID,
                p.ProjectName,
                COUNT(t.TeamID) AS TeamCount

            FROM Projects p

            LEFT JOIN Teams t
                ON p.ProjectID = t.ProjectID

            WHERE p.ClientID = @ClientID

            GROUP BY
                p.ProjectID,
                p.ProjectName

            ORDER BY p.ProjectName
        "

        Using connection As New SqlConnection(
            connectionString
        )

            Using command As New SqlCommand(
                query,
                connection
            )

                command.Parameters.AddWithValue(
                    "@ClientID",
                    clientID
                )

                Using adapter As New SqlDataAdapter(
                    command
                )

                    Dim table As New DataTable()

                    adapter.Fill(table)

                    rptProjects.DataSource = table
                    rptProjects.DataBind()

                End Using

            End Using

        End Using

    End Sub

End Class