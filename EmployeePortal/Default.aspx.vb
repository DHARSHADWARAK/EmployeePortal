Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Class _Default
    Inherits System.Web.UI.Page


    Protected Sub Page_Load(
        sender As Object,
        e As EventArgs
    ) Handles Me.Load

        If Not IsPostBack Then

            LoadStatistics()
            LoadClients()

        End If

    End Sub


    ' =========================================================
    ' LOAD DASHBOARD STATISTICS
    ' =========================================================

    Private Sub LoadStatistics()

        Dim connectionString As String =
            ConfigurationManager.ConnectionStrings(
                "EmployeePortalDB"
            ).ConnectionString


        Dim query As String = "

            SELECT
                (SELECT COUNT(*)
                 FROM Employees
                 WHERE IsActive = 1) AS EmployeeCount,

                (SELECT COUNT(*)
                 FROM Clients) AS ClientCount,

                (SELECT COUNT(*)
                 FROM Projects) AS ProjectCount,

                (SELECT COUNT(*)
                 FROM Teams) AS TeamCount

        "


        Using connection As New SqlConnection(
            connectionString
        )

            Using command As New SqlCommand(
                query,
                connection
            )

                connection.Open()


                Using reader As SqlDataReader =
                    command.ExecuteReader()

                    If reader.Read() Then

                        lblEmployeeCount.Text =
                            reader("EmployeeCount").ToString()

                        lblClientCount.Text =
                            reader("ClientCount").ToString()

                        lblProjectCount.Text =
                            reader("ProjectCount").ToString()

                        lblTeamCount.Text =
                            reader("TeamCount").ToString()

                    End If

                End Using

            End Using

        End Using

    End Sub


    ' =========================================================
    ' LOAD CLIENTS
    ' =========================================================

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
                ON p.ClientID = c.ClientID

            GROUP BY
                c.ClientID,
                c.ClientName

            ORDER BY
                c.ClientName

        "


        Using connection As New SqlConnection(
            connectionString
        )

            Using command As New SqlCommand(
                query,
                connection
            )

                Using adapter As New SqlDataAdapter(
                    command
                )

                    Dim table As New DataTable()

                    adapter.Fill(table)


                    rptClients.DataSource =
                        table

                    rptClients.DataBind()

                End Using

            End Using

        End Using

    End Sub

End Class