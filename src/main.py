"""
Hotel Booking System - Main Application
Main entry point for the hotel booking reports application.
Provides a menu-driven interface to generate various reports.
"""

import sys
from reports import ReportGenerator
from config import print_config


def print_banner():
    """Print application banner"""
    print(" " * 15 + "HOTEL BOOKING MANAGEMENT SYSTEM")
    print(" " * 20 + "Reports Generator v1.0")


def print_menu():
    """Print main menu"""
    print("MAIN MENU - Available Reports:")
    print("-" * 70)
    print("1. Room Occupancy Report (Complexity: 5)")
    print("2. Hotel Profitability Report (Complexity: 7)")
    print("3. Top Clients Report (Complexity: 8)")
    print("4. Generate ALL 3 Reports")
    print("5. Generate ALL 3 Reports + Export to CSV")
    print("6. Generate ALL 3 Reports + Export to Excel")
    print("7. Generate ALL Reports + Show Charts")
    print("8. Room Occupancy Chart Only")
    print("9. Hotel Profitability Chart Only")
    print("10. Top Clients Chart Only")
    print("11. Show Database Configuration")
    print("0. Exit")


def main():
    """Main application loop"""
    print_banner()
    
    # Initialize report generator
    try:
        generator = ReportGenerator()
    except Exception as e:
        print(f"\nError: Could not connect to database")
        print(f"{e}")
        print("\nPlease check your database configuration in config.py")
        return
    
    while True:
        print_menu()
        
        try:
            choice = input("\nEnter your choice (0-11): ").strip()
            
            if choice == "0":
                print("\nExiting application...")
                break
            
            elif choice == "1":
                df = generator.generate_room_occupancy_report()
                if df is not None:
                    export = input("\nExport to CSV? (y/n): ").strip().lower()
                    if export == 'y':
                        filename = input("Enter filename (or press Enter for default): ").strip()
                        if not filename:
                            filename = "room_occupancy.csv"
                        generator.export_to_csv(df, filename)
            
            elif choice == "2":
                df = generator.generate_hotel_profitability_report()
                if df is not None:
                    export = input("\nExport to CSV? (y/n): ").strip().lower()
                    if export == 'y':
                        filename = input("Enter filename (or press Enter for default): ").strip()
                        if not filename:
                            filename = "hotel_profitability.csv"
                        generator.export_to_csv(df, filename)
            
            elif choice == "3":
                df = generator.generate_top_clients_report()
                if df is not None:
                    export = input("\nExport to CSV? (y/n): ").strip().lower()
                    if export == 'y':
                        filename = input("Enter filename (or press Enter for default): ").strip()
                        if not filename:
                            filename = "top_clients.csv"
                        generator.export_to_csv(df, filename)
            
            elif choice == "4":
                generator.generate_all_reports(export_csv=False, export_excel=False)
            
            elif choice == "5":
                generator.generate_all_reports(export_csv=True, export_excel=False)
            
            elif choice == "6":
                try:
                    generator.generate_all_reports(export_csv=False, export_excel=True)
                except Exception as e:
                    print(f"\nError exporting to Excel: {e}")
                    print("Note: Excel export requires 'openpyxl' library")
                    print("Install with: pip install openpyxl")
            
            elif choice == "7":
                print("Generating all reports with visualization")
                
                df1 = generator.generate_room_occupancy_report()
                if df1 is not None:
                    generator.visualize_room_occupancy(df1)
                
                df2 = generator.generate_hotel_profitability_report()
                if df2 is not None:
                    generator.visualize_hotel_profitability(df2)
                
                df3 = generator.generate_top_clients_report()
                if df3 is not None:
                    generator.visualize_top_clients(df3)

                print("\nAll reports and charts generated successfully!")

            elif choice == "8":
                df = generator.generate_room_occupancy_report()
                if df is not None:
                    generator.visualize_room_occupancy(df)

            elif choice == "9":
                df = generator.generate_hotel_profitability_report()
                if df is not None:
                    generator.visualize_hotel_profitability(df)

            elif choice == "10":
                df = generator.generate_top_clients_report()
                if df is not None:
                    generator.visualize_top_clients(df)

            elif choice == "11":
                print_config()

            else:
                print("\nInvalid choice. Please enter a number between 0 and 11.")

            # Wait for user to continue
            if choice != "0":
                input("\nPress Enter to continue...")

        except KeyboardInterrupt:
            print("\n\nExiting application...")
            break

        except Exception as e:
            print(f"\nAn error occurred: {e}")
            input("\nPress Enter to continue...")

    print("Thank you for using Hotel Booking Management System!")


if __name__ == "__main__":
    main()
