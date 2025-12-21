"""
Hotel Booking System - Reports Module
Generates reports by calling stored procedures and formats output.
Includes exactly 3 reports with complexity 5, 7, and 8.
"""

import pandas as pd
import matplotlib.pyplot as plt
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
    
    def visualize_room_occupancy(self, df):
        """
        Create bar chart for room occupancy report
        Shows total reservations by hotel and room type
        """
        if df is None or df.empty:
            print("No data to visualize")
            return
        
        # Group by hotel and sum reservations
        hotel_data = df.groupby('HOTEL_NAME')['TOTAL_RESERVATIONS'].sum().sort_values(ascending=False)
        
        # Create figure with 2 subplots
        fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(14, 6))
        
        # Chart 1: Reservations by Hotel
        colors = plt.cm.Set3(range(len(hotel_data)))
        ax1.bar(range(len(hotel_data)), hotel_data.values, color=colors)
        ax1.set_xlabel('Hotel', fontsize=10)
        ax1.set_ylabel('Total Reservations', fontsize=10)
        ax1.set_title('Total Reservations by Hotel', fontsize=12, fontweight='bold')
        ax1.set_xticks(range(len(hotel_data)))
        ax1.set_xticklabels(hotel_data.index, rotation=45, ha='right', fontsize=9)
        ax1.grid(axis='y', alpha=0.3)
        
        # Chart 2: Reservations by Room Type
        room_type_data = df.groupby('TYPE_NAME')['TOTAL_RESERVATIONS'].sum().sort_values(ascending=False)
        colors2 = plt.cm.Pastel1(range(len(room_type_data)))
        ax2.bar(range(len(room_type_data)), room_type_data.values, color=colors2)
        ax2.set_xlabel('Room Type', fontsize=10)
        ax2.set_ylabel('Total Reservations', fontsize=10)
        ax2.set_title('Total Reservations by Room Type', fontsize=12, fontweight='bold')
        ax2.set_xticks(range(len(room_type_data)))
        ax2.set_xticklabels(room_type_data.index, rotation=45, ha='right', fontsize=9)
        ax2.grid(axis='y', alpha=0.3)
        
        plt.tight_layout()
        
        # Save chart with fixed filename
        filename = "images/chart_room_occupancy.png"
        plt.savefig(filename, dpi=150, bbox_inches='tight')
        print(f"\nChart saved: {filename}")
        
        # Show chart
        plt.show()
    
    def visualize_hotel_profitability(self, df):
        """
        Create charts for hotel profitability report
        Shows revenue breakdown and comparison
        """
        if df is None or df.empty:
            print("No data to visualize")
            return
        
        # Create figure with 2 subplots
        fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(14, 6))
        
        # Chart 1: Total Revenue by Hotel
        hotels = df['HOTEL_NAME']
        revenue = df['TOTAL_REVENUE']
        colors = plt.cm.viridis(range(len(hotels)))
        
        bars = ax1.barh(range(len(hotels)), revenue, color=colors)
        ax1.set_xlabel('Total Revenue ($)', fontsize=10)
        ax1.set_ylabel('Hotel', fontsize=10)
        ax1.set_title('Total Revenue by Hotel', fontsize=12, fontweight='bold')
        ax1.set_yticks(range(len(hotels)))
        ax1.set_yticklabels(hotels, fontsize=9)
        ax1.grid(axis='x', alpha=0.3)
        
        # Add value labels on bars
        for i, (bar, val) in enumerate(zip(bars, revenue)):
            ax1.text(val, i, f' ${val:,.0f}', va='center', fontsize=8)
        
        # Chart 2: Revenue Breakdown (Rooms vs Services) - Pie Chart
        total_room_revenue = df['REVENUE_FROM_ROOMS'].sum()
        total_service_revenue = df['REVENUE_FROM_SERVICES'].sum()
        
        sizes = [total_room_revenue, total_service_revenue]
        labels = ['Room Revenue', 'Service Revenue']
        colors2 = ['#ff9999', '#66b3ff']
        explode = (0.05, 0)
        
        ax2.pie(sizes, explode=explode, labels=labels, colors=colors2, autopct='%1.1f%%',
                shadow=True, startangle=90, textprops={'fontsize': 10})
        ax2.set_title('Revenue Breakdown: Rooms vs Services', fontsize=12, fontweight='bold')
        
        plt.tight_layout()
        
        # Save chart with fixed filename
        filename = "images/chart_hotel_profitability.png"
        plt.savefig(filename, dpi=150, bbox_inches='tight')
        print(f"\nChart saved: {filename}")
        
        # Show chart
        plt.show()
    
    def visualize_top_clients(self, df):
        """
        Create bar chart for top clients report
        Shows revenue by top clients
        """
        if df is None or df.empty:
            print("No data to visualize")
            return
        
        # Show all clients (not limited to 10)
        top_clients = df.sort_values('TOTAL_REVENUE', ascending=True)  # Ascending for horizontal bar
        
        # Create figure
        fig, ax = plt.subplots(figsize=(10, max(6, len(top_clients) * 0.4)))
        
        # Professional color scheme by client type
        colors_map = {
            'VIP': '#2E86AB',        # Professional blue
            'Corporate': '#A23B72',  # Professional purple
            'Standard': '#F18F01'    # Professional orange
        }
        colors = [colors_map.get(ct, '#95e1d3') for ct in top_clients['CLIENT_TYPE']]
        
        # Create horizontal bar chart
        y_pos = range(len(top_clients))
        bars = ax.barh(y_pos, top_clients['TOTAL_REVENUE'], color=colors, edgecolor='white', linewidth=0.7)
        
        ax.set_xlabel('Total Revenue ($)', fontsize=11, fontweight='bold')
        ax.set_ylabel('Client', fontsize=11, fontweight='bold')
        ax.set_title('Top Clients by Revenue', fontsize=13, fontweight='bold', pad=15)
        ax.set_yticks(y_pos)
        ax.set_yticklabels(top_clients['CLIENT_NAME'], fontsize=9)
        ax.grid(axis='x', alpha=0.3, linestyle='--')
        
        # Add value labels
        for i, (bar, val) in enumerate(zip(bars, top_clients['TOTAL_REVENUE'])):
            ax.text(val, i, f' ${val:,.0f}', va='center', fontsize=8, fontweight='bold')
        
        # Add legend for client types
        from matplotlib.patches import Patch
        legend_elements = [
            Patch(facecolor='#2E86AB', edgecolor='white', label='VIP'),
            Patch(facecolor='#A23B72', edgecolor='white', label='Corporate'),
            Patch(facecolor='#F18F01', edgecolor='white', label='Standard')
        ]
        ax.legend(handles=legend_elements, loc='lower right', fontsize=9, framealpha=0.9)
        
        # Set background color
        ax.set_facecolor('#F8F9FA')
        fig.patch.set_facecolor('white')
        
        plt.tight_layout()
        
        # Save chart with fixed filename
        filename = "images/chart_top_clients.png"
        plt.savefig(filename, dpi=150, bbox_inches='tight')
        print(f"\nChart saved: {filename}")
        
        # Show chart
        plt.show()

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
