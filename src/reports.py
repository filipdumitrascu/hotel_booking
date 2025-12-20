"""
Hotel Booking System - Reports Module
Generates reports by calling stored procedures and formats output.
Includes exactly 3 reports with complexity 5, 7, and 8.
"""

import pandas as pd
from datetime import datetime
from database import DatabaseConnection


class ReportGenerator:
    """Handles report generation and export"""

    def __init__(self):
        """Initialize report generator with database connection"""
        self.db = DatabaseConnection()
        self.db.connect()

    def __del__(self):
        """Cleanup: disconnect from database"""
        if self.db:
            self.db.disconnect()

    def _to_dataframe(self, columns, rows):
        """
        Convert query results to pandas DataFrame
        
        Args:
            columns (list): Column names
            rows (list): Row data
        
        Returns:
            DataFrame: Pandas DataFrame with results
        """
        if not columns or not rows:
            return pd.DataFrame()
        
        return pd.DataFrame(rows, columns=columns)
    
    def generate_room_occupancy_report(self):
        """
        REPORT 1: Room Occupancy by Hotel and Room Type
        Complexity: 5 (3 JOIN + 1 WHERE + 1 GROUP BY)
        """
        print("REPORT 1: Room Occupancy by Hotel and Room Type (Last 3 Months)")
        print("Complexity: 5")

        columns, rows = self.db.call_procedure_with_cursor("get_room_occupancy_report")

        if not rows:
            print("No data available for this report")
            return None

        df = self._to_dataframe(columns, rows)

        # Display formatted report
        print("\n" + df.to_string(index=False))
        print(f"\nTotal hotels analyzed: {df['HOTEL_NAME'].nunique()}")
        print(f"Total room types: {df['TYPE_NAME'].nunique()}")
        print(f"Total reservations: {df['TOTAL_RESERVATIONS'].sum()}")
        
        return df
    
    def generate_hotel_profitability_report(self):
        """
        REPORT 2: Hotel Profitability with Services Revenue
        Complexity: 7 (3 JOIN + 1 LEFT JOIN + 2 WHERE + 1 GROUP BY)
        """
        print("REPORT 2: Hotel Profitability Analysis (Last 6 Months)")
        print("Complexity: 7")
        
        columns, rows = self.db.call_procedure_with_cursor("get_hotel_profitability_report")
        
        if not rows:
            print("No data available for this report")
            return None
        
        df = self._to_dataframe(columns, rows)
        
        # Display formatted report
        print("\n" + df.to_string(index=False))
        print(f"\nTotal revenue across all hotels: ${df['TOTAL_REVENUE'].sum():,.2f}")
        print(f"Average revenue per hotel: ${df['TOTAL_REVENUE'].mean():,.2f}")
        print(f"Best performing hotel: {df.iloc[0]['HOTEL_NAME']} (${df.iloc[0]['TOTAL_REVENUE']:,.2f})")
        
        # Revenue breakdown
        total_room_revenue = df['REVENUE_FROM_ROOMS'].sum()
        total_service_revenue = df['REVENUE_FROM_SERVICES'].sum()
        
        print(f"\n--- Revenue Breakdown ---")
        print(f"Room Revenue: ${total_room_revenue:,.2f} ({total_room_revenue/(total_room_revenue+total_service_revenue)*100:.1f}%)")
        print(f"Service Revenue: ${total_service_revenue:,.2f} ({total_service_revenue/(total_room_revenue+total_service_revenue)*100:.1f}%)")
        
        return df
    
    def generate_top_clients_report(self):
        """
        REPORT 3: Top Clients with Revenue and Service Usage
        Complexity: 8 (4 JOIN + 1 LEFT JOIN + 2 WHERE + 1 GROUP BY + 1 HAVING)
        """
        print("REPORT 3: Top Clients (High Value Customers)")
        print("Complexity: 8")

        columns, rows = self.db.call_procedure_with_cursor("get_top_clients_report")

        if not rows:
            print("No data available for this report")
            return None

        df = self._to_dataframe(columns, rows)

        # Display formatted report
        print("\n" + df.to_string(index=False))
        print(f"\nTotal VIP clients identified: {len(df[df['CLIENT_TYPE'] == 'VIP'])}")
        print(f"Total revenue from top clients: ${df['TOTAL_REVENUE'].sum():,.2f}")
        print(f"Average revenue per top client: ${df['TOTAL_REVENUE'].mean():,.2f}")

        # Show top 5 spenders
        print("\n--- Top 5 Highest Spenders ---")
        top5 = df.nlargest(5, 'TOTAL_REVENUE')[['CLIENT_NAME', 'CLIENT_TYPE', 'TOTAL_REVENUE']]
        print(top5.to_string(index=False))

        return df

    def export_to_csv(self, df, filename):
        """
        Export DataFrame to CSV file
        
        Args:
            df (DataFrame): Data to export
            filename (str): Output filename
        """
        if df is None or df.empty:
            print(f"No data to export to {filename}")
            return
        
        try:
            df.to_csv(filename, index=False)
            print(f"\nReport exported to: {filename}")
        except Exception as e:
            print(f"Error exporting to CSV: {e}")
    
    def export_to_excel(self, df, filename, sheet_name="Report"):
        """
        Export DataFrame to Excel file
        
        Args:
            df (DataFrame): Data to export
            filename (str): Output filename
            sheet_name (str): Excel sheet name
        """
        if df is None or df.empty:
            print(f"No data to export to {filename}")
            return
        
        try:
            df.to_excel(filename, sheet_name=sheet_name, index=False)
            print(f"\nReport exported to: {filename}")
        except Exception as e:
            print(f"Error exporting to Excel: {e}")
    
    def generate_all_reports(self, export_csv=False, export_excel=False):
        """
        Generate all 3 reports at once
        
        Args:
            export_csv (bool): Export reports to CSV files
            export_excel (bool): Export reports to Excel files
        """
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")

        # Report 1 - Complexity 5
        df1 = self.generate_room_occupancy_report()
        if export_csv and df1 is not None:
            self.export_to_csv(df1, f"report1_room_occupancy_{timestamp}.csv")
        if export_excel and df1 is not None:
            self.export_to_excel(df1, f"report1_room_occupancy_{timestamp}.xlsx")

        # Report 2 - Complexity 7
        df2 = self.generate_hotel_profitability_report()
        if export_csv and df2 is not None:
            self.export_to_csv(df2, f"report2_hotel_profitability_{timestamp}.csv")
        if export_excel and df2 is not None:
            self.export_to_excel(df2, f"report2_hotel_profitability_{timestamp}.xlsx")

        # Report 3 - Complexity 8
        df3 = self.generate_top_clients_report()
        if export_csv and df3 is not None:
            self.export_to_csv(df3, f"report3_top_clients_{timestamp}.csv")
        if export_excel and df3 is not None:
            self.export_to_excel(df3, f"report3_top_clients_{timestamp}.xlsx")

        print("All 3 reports generated successfully!")


if __name__ == "__main__":
    # Test report generation when module is executed directly
    generator = ReportGenerator()
    generator.generate_all_reports(export_csv=True)
