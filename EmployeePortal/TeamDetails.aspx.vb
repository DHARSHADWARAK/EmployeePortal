Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Class TeamDetails
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(
        sender As Object,
        e As EventArgs
    ) Handles Me.Load

        If Not IsPostBack Then

            Dim teamID As Integer

            If Integer.TryParse(
                Request.QueryString("TeamID"),
                teamID
            ) Then

                LoadTeam(teamID)
                LoadEmployees(teamID)

            End If

        End If

    End Sub


    Private Sub LoadTeam(teamID As Integer)

        Dim connectionString As String =
            ConfigurationManager.ConnectionStrings(
                "EmployeePortalDB"
            ).ConnectionString

        Dim query As String = "
            SELECT TeamName
            FROM Teams
            WHERE TeamID = @TeamID
        "

        Using connection As New SqlConnection(
            connectionString
        )

            Using command As New SqlCommand(
                query,
                connection
            )

                command.Parameters.AddWithValue(
                    "@TeamID",
                    teamID
                )

                connection.Open()

                Dim result As Object =
                    command.ExecuteScalar()

                If result IsNot Nothing Then

                    lblTeamName.Text =
                        result.ToString()

                End If

            End Using

        End Using

    End Sub


    Private Sub LoadEmployees(teamID As Integer)

        Dim connectionString As String =
            ConfigurationManager.ConnectionStrings(
                "EmployeePortalDB"
            ).ConnectionString

        Dim query As String = "
            SELECT
                e.EmployeeID,

                e.EmployeeCode,

                e.FirstName + ' ' + e.LastName
                    AS EmployeeName,

                d.DesignationName

            FROM Employees e

            LEFT JOIN Designations d
                ON e.DesignationID = d.DesignationID

            WHERE e.TeamID = @TeamID
              AND e.IsActive = 1

            ORDER BY
                e.FirstName,
                e.LastName
        "

        Using connection As New SqlConnection(
            connectionString
        )

            Using command As New SqlCommand(
                query,
                connection
            )

                command.Parameters.AddWithValue(
                    "@TeamID",
                    teamID
                )

                Using adapter As New SqlDataAdapter(
                    command
                )

                    Dim table As New DataTable()

                    adapter.Fill(table)

                    rptEmployees.DataSource = table
                    rptEmployees.DataBind()

                End Using

            End Using

        End Using

    End Sub

End Class