"""
Hotel Booking System - Database Connection Module
Handles database connections and stored procedure calls.
"""

import oracledb
from config import CONNECTION_STRING, DB_DSN, DB_USER, DB_PASSWORD


class DatabaseConnection:
    """Manages Oracle database connections and procedure calls"""
    
    def __init__(self):
        """Initialize database connection"""
        self.connection = None
        self.cursor = None
    
    def connect(self):
        """Establish connection to Oracle database"""
        try:
            self.connection = oracledb.connect(user=DB_USER, password=DB_PASSWORD, dsn=DB_DSN)
            self.cursor = self.connection.cursor()
            print(f"Successfully connected to Oracle database: {DB_DSN}")
            return True

        except oracledb.Error as error:
            print(f"Error connecting to Oracle database:")
            print(f"{error}")
            return False

    def disconnect(self):
        """Close database connection"""
        if self.cursor:
            self.cursor.close()
        if self.connection:
            self.connection.close()
            print("Database connection closed")

    def call_procedure_with_cursor(self, procedure_name, params=None):
        """
        Call a stored procedure that returns a SYS_REFCURSOR

        Args:
            procedure_name (str): Name of the stored procedure
            params (list): List of input parameters (optional)

        Returns:
            tuple: (column_names, rows) where:
                - column_names: list of column names
                - rows: list of tuples containing row data
        """
        if not self.connection:
            print("No active database connection")
            return None, None
        try:
            # Create output cursor variable
            ref_cursor = self.connection.cursor()

            # Prepare parameters list
            if params is None:
                params = []

            # Add output cursor as last parameter
            call_params = params + [ref_cursor]

            # Call the stored procedure
            self.cursor.callproc(procedure_name, call_params)

            # Get the result cursor (it's already the ref_cursor we passed)
            result_cursor = call_params[-1]

            # Extract column names
            column_names = [desc[0] for desc in result_cursor.description]

            # Fetch all rows
            rows = result_cursor.fetchall()

            print(f"Procedure '{procedure_name}' executed successfully")
            print(f"Retrieved {len(rows)} rows with {len(column_names)} columns")

            return column_names, rows

        except oracledb.Error as error:
            print(f"Error calling procedure '{procedure_name}':")
            print(f"{error}")
            return None, None

    def execute_query(self, query, params=None):
        """
        Execute a SQL query directly

        Args:
            query (str): SQL query to execute
            params (dict): Query parameters (optional)

        Returns:
            tuple: (column_names, rows)
        """
        if not self.connection:
            print("No active database connection")
            return None, None

        try:
            if params:
                self.cursor.execute(query, params)
            else:
                self.cursor.execute(query)

            # Extract column names
            column_names = [desc[0] for desc in self.cursor.description]

            # Fetch all rows
            rows = self.cursor.fetchall()

            print(f"Query executed successfully")
            print(f"Retrieved {len(rows)} rows")

            return column_names, rows

        except oracledb.Error as error:
            print(f"Error executing query:")
            print(f"{error}")
            return None, None


def test_connection():
    """Test database connection"""
    print("Testing Database Connection")

    db = DatabaseConnection()

    if db.connect():
        # Test a simple query
        columns, rows = db.execute_query("SELECT COUNT(*) FROM hotels")
        
        if rows:
            print(f"\nHotels in database: {rows[0][0]}")
        
        db.disconnect()
        return True
    else:
        return False


if __name__ == "__main__":
    # Run connection test when module is executed directly
    test_connection()
