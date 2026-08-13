Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Class Employees
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

        If Not IsPostBack Then
            LoadEmployees()
        End If

    End Sub

    Private Sub LoadEmployees(Optional searchText As String = "")

        Dim connectionString As String =
        ConfigurationManager.ConnectionStrings(
            "EmployeePortalDB"
        ).ConnectionString

        Dim query As String = "
        SELECT
            e.EmployeeID,
            e.EmployeeCode,
            e.FirstName + ' ' + e.LastName AS EmployeeName,
            d.DesignationName,
            ISNULL(t.TeamName, 'Not currently allocated') AS TeamName,
            ISNULL(
                m.FirstName + ' ' + m.LastName,
                'Top Level'
            ) AS ReportsTo

        FROM Employees e

        LEFT JOIN Designations d
            ON e.DesignationID = d.DesignationID

        LEFT JOIN Teams t
            ON e.TeamID = t.TeamID

        LEFT JOIN Employees m
            ON e.ManagerID = m.EmployeeID

        WHERE e.IsActive = 1
    "

        ' Add search condition
        If searchText <> "" Then

            query &= "
            AND (
                e.EmployeeCode LIKE @Search
                OR e.FirstName + ' ' + e.LastName LIKE @Search
                OR d.DesignationName LIKE @Search
                OR t.TeamName LIKE @Search
                OR m.FirstName + ' ' + m.LastName LIKE @Search
            )
        "

        End If

        query &= "
        ORDER BY e.FirstName, e.LastName
    "


        Using connection As New SqlConnection(connectionString)

            Using command As New SqlCommand(query, connection)

                If searchText <> "" Then

                    command.Parameters.AddWithValue(
                    "@Search",
                    "%" & searchText & "%"
                )

                End If


                Using adapter As New SqlDataAdapter(command)

                    Dim table As New DataTable()

                    adapter.Fill(table)

                    gvEmployees.DataSource = table

                    gvEmployees.DataBind()

                End Using

            End Using

        End Using

    End Sub
    Protected Sub btnSearch_Click(
    sender As Object,
    e As EventArgs
)

        LoadEmployees(txtSearch.Text.Trim())

    End Sub

    Protected Sub btnClear_Click(
    sender As Object,
    e As EventArgs
)

        txtSearch.Text = ""

        LoadEmployees()

    End Sub
    Protected Sub Employee_Click(
    sender As Object,
    e As CommandEventArgs)

        Dim employeeID As Integer = Convert.ToInt32(e.CommandArgument)

        LoadEmployeeProfile(employeeID)

        ScriptManager.RegisterStartupScript(
            Me,
            Me.GetType(),
            "ShowEmployeeModal",
            "showEmployeeModal();",
            True
        )

    End Sub
    Private Sub LoadEmployeeProfile(employeeID As Integer)

        Dim connectionString As String =
            ConfigurationManager.ConnectionStrings(
                "EmployeePortalDB"
            ).ConnectionString

        Dim query As String = "
        SELECT
            e.EmployeeCode,
            e.FirstName + ' ' + e.LastName AS EmployeeName,
            d.DesignationName,

            ISNULL(t.TeamName, 'Not currently allocated') AS TeamName,

            ISNULL(
                m.FirstName + ' ' + m.LastName,
                'Top Level'
            ) AS ManagerName,

            ISNULL(p.ProjectName, 'Not currently allocated') AS ProjectName,

            ISNULL(c.ClientName, 'Not currently allocated') AS ClientName

        FROM Employees e

        LEFT JOIN Designations d
            ON e.DesignationID = d.DesignationID

        LEFT JOIN Teams t
            ON e.TeamID = t.TeamID

        LEFT JOIN Employees m
            ON e.ManagerID = m.EmployeeID

        LEFT JOIN Projects p
            ON t.ProjectID = p.ProjectID

        LEFT JOIN Clients c
            ON p.ClientID = c.ClientID

        WHERE e.EmployeeID = @EmployeeID
    "

        Using connection As New SqlConnection(connectionString)

            Using command As New SqlCommand(query, connection)

                command.Parameters.AddWithValue(
                    "@EmployeeID",
                    employeeID
                )

                connection.Open()

                Using reader As SqlDataReader =
                    command.ExecuteReader()

                    If reader.Read() Then

                        lblEmployeeName.Text =
                            reader("EmployeeName").ToString()

                        lblEmployeeCode.Text =
                            reader("EmployeeCode").ToString()

                        lblDesignation.Text =
                            reader("DesignationName").ToString()

                        lblTeam.Text =
                            reader("TeamName").ToString()

                        lblManager.Text =
                            reader("ManagerName").ToString()

                        lblProject.Text =
                            reader("ProjectName").ToString()

                        lblClient.Text =
                            reader("ClientName").ToString()

                    End If

                End Using

            End Using

        End Using

    End Sub
End Class