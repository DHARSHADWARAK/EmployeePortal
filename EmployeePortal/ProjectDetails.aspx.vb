Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration
Imports System.Text
Imports System.Web

Public Class ProjectDetails
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(
        sender As Object,
        e As EventArgs
    ) Handles Me.Load

        If Not IsPostBack Then

            Dim projectID As Integer

            If Integer.TryParse(
                Request.QueryString("ProjectID"),
                projectID
            ) Then

                LoadProject(projectID)
                LoadTeams(projectID)

            End If

        End If

    End Sub


    ' =========================================================
    ' LOAD PROJECT
    ' =========================================================

    Private Sub LoadProject(projectID As Integer)

        Dim connectionString As String =
            ConfigurationManager.ConnectionStrings(
                "EmployeePortalDB"
            ).ConnectionString

        Dim query As String = "
            SELECT
                ProjectName
            FROM Projects
            WHERE ProjectID = @ProjectID
        "

        Using connection As New SqlConnection(connectionString)

            Using command As New SqlCommand(
                query,
                connection
            )

                command.Parameters.AddWithValue(
                    "@ProjectID",
                    projectID
                )

                connection.Open()

                Dim result As Object =
                    command.ExecuteScalar()

                If result IsNot Nothing Then

                    lblProjectName.Text =
                        result.ToString()

                End If

            End Using

        End Using

    End Sub


    ' =========================================================
    ' LOAD TEAMS
    ' =========================================================

    Private Sub LoadTeams(projectID As Integer)

        Dim connectionString As String =
            ConfigurationManager.ConnectionStrings(
                "EmployeePortalDB"
            ).ConnectionString

        Dim query As String = "
            SELECT
                t.TeamID,
                t.TeamName,
                COUNT(e.EmployeeID) AS EmployeeCount

            FROM Teams t

            LEFT JOIN Employees e
                ON e.TeamID = t.TeamID
                AND e.IsActive = 1

            WHERE t.ProjectID = @ProjectID

            GROUP BY
                t.TeamID,
                t.TeamName

            ORDER BY
                t.TeamName
        "

        Using connection As New SqlConnection(connectionString)

            Using command As New SqlCommand(
                query,
                connection
            )

                command.Parameters.AddWithValue(
                    "@ProjectID",
                    projectID
                )

                Using adapter As New SqlDataAdapter(
                    command
                )

                    Dim table As New DataTable()

                    adapter.Fill(table)

                    rptTeams.DataSource = table

                    rptTeams.DataBind()

                End Using

            End Using

        End Using

    End Sub


    ' =========================================================
    ' TEAM CLICK
    ' =========================================================

    Protected Sub Team_Click(
        sender As Object,
        e As CommandEventArgs
    )

        Dim teamID As Integer

        If Not Integer.TryParse(
            e.CommandArgument.ToString(),
            teamID
        ) Then

            Return

        End If

        LoadTeamOrganization(teamID)

        ScriptManager.RegisterStartupScript(
            Me,
            Me.GetType(),
            "ShowTeamModal",
            "showTeamModal();",
            True
        )

    End Sub


    ' =========================================================
    ' LOAD TEAM ORGANIZATION
    ' =========================================================

    Private Sub LoadTeamOrganization(teamID As Integer)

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

        ISNULL(
            d.DesignationName,
            'Employee'
        ) AS DesignationName,

        e.ManagerID,

        ISNULL(
            m.FirstName + ' ' + m.LastName,
            ''
        ) AS ManagerName,

        ISNULL(
            m.EmployeeCode,
            ''
        ) AS ManagerCode,

        ISNULL(
            md.DesignationName,
            ''
        ) AS ManagerDesignation,

        ISNULL(
            mt.TeamName,
            'Not currently allocated'
        ) AS ManagerTeam,

        ISNULL(
            mp.ProjectName,
            'Not currently allocated'
        ) AS ManagerProject,

        ISNULL(
            mc.ClientName,
            'Not currently allocated'
        ) AS ManagerClient,

        t.TeamName,

        ISNULL(
            p.ProjectName,
            'Not currently allocated'
        ) AS ProjectName,

        ISNULL(
            c.ClientName,
            'Not currently allocated'
        ) AS ClientName

    FROM Employees e

    LEFT JOIN Designations d
        ON e.DesignationID = d.DesignationID

    LEFT JOIN Teams t
        ON e.TeamID = t.TeamID

    LEFT JOIN Projects p
        ON t.ProjectID = p.ProjectID

    LEFT JOIN Clients c
        ON p.ClientID = c.ClientID


    -- Manager

    LEFT JOIN Employees m
        ON e.ManagerID = m.EmployeeID

    LEFT JOIN Designations md
        ON m.DesignationID = md.DesignationID

    LEFT JOIN Teams mt
        ON m.TeamID = mt.TeamID

    LEFT JOIN Projects mp
        ON mt.ProjectID = mp.ProjectID

    LEFT JOIN Clients mc
        ON mp.ClientID = mc.ClientID


    WHERE
        e.TeamID = @TeamID
        AND e.IsActive = 1

    ORDER BY
        e.ManagerID,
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

                connection.Open()

                Using reader As SqlDataReader =
                    command.ExecuteReader()

                    Dim employees As New List(Of EmployeeNode)

                    Dim teamName As String = ""

                    While reader.Read()

                        Dim employee As New EmployeeNode

                        ' Employee information
                        employee.EmployeeID =
    Convert.ToInt32(
        reader("EmployeeID")
    )

                        employee.EmployeeCode =
    reader("EmployeeCode").ToString()

                        employee.EmployeeName =
    reader("EmployeeName").ToString()

                        employee.Designation =
    reader("DesignationName").ToString()


                        ' Manager information
                        If reader("ManagerID") Is DBNull.Value Then

                            employee.ManagerID = Nothing

                        Else

                            employee.ManagerID =
        Convert.ToInt32(
            reader("ManagerID")
        )

                        End If

                        employee.ManagerName =
    reader("ManagerName").ToString()

                        employee.ManagerCode =
    reader("ManagerCode").ToString()

                        employee.ManagerDesignation =
    reader("ManagerDesignation").ToString()

                        employee.ManagerTeam =
    reader("ManagerTeam").ToString()

                        employee.ManagerProject =
    reader("ManagerProject").ToString()

                        employee.ManagerClient =
    reader("ManagerClient").ToString()


                        ' Employee's team/project/client
                        employee.TeamName =
    reader("TeamName").ToString()

                        employee.ProjectName =
    reader("ProjectName").ToString()

                        employee.ClientName =
    reader("ClientName").ToString()

                        teamName =
                            employee.TeamName

                        employees.Add(employee)

                    End While


                    lblOverlayTeamName.Text =
                        teamName


                    litOrganizationChart.Text =
                        BuildOrganizationChart(
                            employees
                        )

                End Using

            End Using

        End Using

    End Sub


    ' =========================================================
    ' BUILD ORGANIZATION CHART
    ' =========================================================

    Private Function BuildOrganizationChart(
        employees As List(Of EmployeeNode)
    ) As String

        If employees.Count = 0 Then

            Return "
                <div style='text-align:center;color:#777;'>
                    No employees found.
                </div>
            "

        End If


        Dim html As New StringBuilder()


        ' -----------------------------------------------------
        ' Find top-level employees
        ' -----------------------------------------------------

        Dim topLevel As New List(Of EmployeeNode)

        For Each employee In employees

            If Not employee.ManagerID.HasValue Then

                topLevel.Add(employee)

            Else

                Dim managerExists As Boolean =
                    employees.Any(
                        Function(x)
                            Return x.EmployeeID =
                                   employee.ManagerID.Value
                        End Function
                    )

                If Not managerExists Then

                    topLevel.Add(employee)

                End If

            End If

        Next


        ' -----------------------------------------------------
        ' If no top-level employee exists
        ' -----------------------------------------------------

        If topLevel.Count = 0 Then

            topLevel.Add(employees(0))

        End If


        ' -----------------------------------------------------
        ' Build hierarchy recursively
        ' -----------------------------------------------------

        Dim visited As New HashSet(Of Integer)

        BuildOrganizationLevel(
            topLevel,
            employees,
            html,
            visited
        )


        ' -----------------------------------------------------
        ' Add any employees not reached
        ' -----------------------------------------------------

        Dim remaining As New List(Of EmployeeNode)

        For Each employee In employees

            If Not visited.Contains(
                employee.EmployeeID
            ) Then

                remaining.Add(employee)

            End If

        Next


        If remaining.Count > 0 Then

            BuildOrganizationLevel(
                remaining,
                employees,
                html,
                visited
            )

        End If


        Return html.ToString()

    End Function


    ' =========================================================
    ' BUILD ONE ORGANIZATION LEVEL
    ' =========================================================

    Private Sub BuildOrganizationLevel(
        levelEmployees As List(Of EmployeeNode),
        allEmployees As List(Of EmployeeNode),
        html As StringBuilder,
        visited As HashSet(Of Integer)
    )

        If levelEmployees.Count = 0 Then

            Return

        End If


        html.AppendLine(
            "<div class='org-level'>"
        )


        For Each employee In levelEmployees

            If visited.Contains(
                employee.EmployeeID
            ) Then

                Continue For

            End If


            visited.Add(
                employee.EmployeeID
            )


            ' -------------------------------------------------
            ' Safely encode values for JavaScript
            ' -------------------------------------------------

            Dim employeeID As String =
                employee.EmployeeID.ToString()

            Dim employeeName As String =
                HttpUtility.JavaScriptStringEncode(
                    employee.EmployeeName
                )

            Dim employeeCode As String =
                HttpUtility.JavaScriptStringEncode(
                    employee.EmployeeCode
                )

            Dim designation As String =
                HttpUtility.JavaScriptStringEncode(
                    employee.Designation
                )

            Dim teamName As String =
                HttpUtility.JavaScriptStringEncode(
                    employee.TeamName
                )

            Dim projectName As String =
                HttpUtility.JavaScriptStringEncode(
                    employee.ProjectName
                )

            Dim clientName As String =
                HttpUtility.JavaScriptStringEncode(
                    employee.ClientName
                )


            ' -------------------------------------------------
            ' Employee
            ' -------------------------------------------------

            html.AppendLine(
                "<div class='org-person'>"
            )
            Dim managerID As String = "0"

            If employee.ManagerID.HasValue Then
                managerID = employee.ManagerID.Value.ToString()
            End If

            Dim managerName As String =
    HttpUtility.JavaScriptStringEncode(
        employee.ManagerName
    )

            Dim managerCode As String =
    HttpUtility.JavaScriptStringEncode(
        employee.ManagerCode
    )

            Dim managerDesignation As String =
    HttpUtility.JavaScriptStringEncode(
        employee.ManagerDesignation
    )

            Dim managerTeam As String =
    HttpUtility.JavaScriptStringEncode(
        employee.ManagerTeam
    )

            Dim managerProject As String =
    HttpUtility.JavaScriptStringEncode(
        employee.ManagerProject
    )

            Dim managerClient As String =
    HttpUtility.JavaScriptStringEncode(
        employee.ManagerClient
    )


            html.AppendLine(
    "<a href='javascript:void(0);' " &
    "class='org-employee' " &
    "onclick=""showEmployeeModal(" &
    employeeID & "," &
    "'" & employeeName & "'," &
    "'" & employeeCode & "'," &
    "'" & designation & "'," &
    "'" & teamName & "'," &
    "'" & projectName & "'," &
"'" & clientName & "'," &
managerID & "," &
"'" & managerName & "'," &
"'" & managerCode & "'," &
"'" & managerDesignation & "'," &
"'" & managerTeam & "'," &
"'" & managerProject & "'," &
"'" & managerClient & "'" &
    ");"">"
)

            html.AppendLine(
                "<div class='org-name'>" &
                HttpUtility.HtmlEncode(
                    employee.EmployeeName
                ) &
                "</div>"
            )


            html.AppendLine(
                "<div class='org-designation'>" &
                HttpUtility.HtmlEncode(
                    employee.Designation
                ) &
                "</div>"
            )


            html.AppendLine(
                "</a>"
            )


            html.AppendLine(
                "</div>"
            )

        Next


        html.AppendLine(
            "</div>"
        )


        ' -----------------------------------------------------
        ' Find children of this level
        ' -----------------------------------------------------

        Dim nextLevel As New List(Of EmployeeNode)


        For Each employee In levelEmployees

            Dim children =
                allEmployees.Where(
                    Function(x)

                        Return x.ManagerID.HasValue AndAlso
                               x.ManagerID.Value =
                               employee.EmployeeID

                    End Function
                ).ToList()


            For Each child In children

                If Not visited.Contains(
                    child.EmployeeID
                ) Then

                    nextLevel.Add(child)

                End If

            Next

        Next


        If nextLevel.Count > 0 Then

            BuildOrganizationLevel(
                nextLevel,
                allEmployees,
                html,
                visited
            )

        End If

    End Sub


    ' =========================================================
    ' EMPLOYEE NODE CLASS
    ' =========================================================

    Private Class EmployeeNode

        Public Property EmployeeID As Integer

        Public Property EmployeeCode As String

        Public Property EmployeeName As String

        Public Property Designation As String

        Public Property ManagerID As Integer?

        Public Property ManagerName As String

        Public Property ManagerCode As String

        Public Property ManagerDesignation As String

        Public Property ManagerTeam As String

        Public Property ManagerProject As String

        Public Property ManagerClient As String

        Public Property TeamName As String

        Public Property ProjectName As String

        Public Property ClientName As String

    End Class
End Class