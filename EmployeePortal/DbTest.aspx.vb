Imports System.Data.SqlClient
Imports System.Configuration

Public Class DbTest
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

        Dim connectionString As String =
            ConfigurationManager.ConnectionStrings("EmployeePortalDB").ConnectionString

        Try
            Using connection As New SqlConnection(connectionString)

                connection.Open()

                Response.Write("Database connection successful!")

            End Using

        Catch ex As Exception

            Response.Write("Database connection failed: " & ex.Message)

        End Try

    End Sub

End Class