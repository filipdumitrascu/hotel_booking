# Hotel Booking Management System
**Database Project - 2025/2026**

**Contributor:** Dumitrascu Filip-Teodor 343C3

---

## 1. Project Description

This system manages hotel reservations across a chain of hotels in Bucharest. It handles multi-hotel operations, room inventory, client management (Standard/VIP/Corporate), reservations, payments, and additional services (spa, breakfast, etc.). The system provides analytical reports for management decisions on occupancy, profitability, and client retention.

**Technical Stack:** Oracle SQL 21c, Python 3.12, oracledb, pandas, matplotlib

---

## 2. Database Description

### 2.1 Database Diagram

![alt text](images/tables_diagram.png)

### 2.2 Table Structure

**Core Entities (4 tables):**
- **HOTELS:** 5 hotels (1-5 star rating, location, contact)
- **ROOM_TYPES:** 4 types (Single, Double, Suite, Deluxe - with base pricing)
- **ROOMS:** 40 rooms (hotel, room type, number, floor, status)
- **CLIENTS:** 50 clients (name, email, phone, type: Standard/VIP/Corporate)

**Transaction Tables (2 tables):**
- **RESERVATIONS:** 50 bookings (client, room, dates, guests, price, status)
- **PAYMENTS:** 47 payments (reservation, amount, method, status, date)

**Service Tables (2 tables):**
- **ADDITIONAL_SERVICES:** 16 services per hotel (spa, breakfast, etc.)
- **RESERVATION_SERVICES:** 39 service bookings

### 2.3 Integrity Constraints

**Primary Keys:** All tables have auto-increment IDs via SEQUENCE + TRIGGER.

**Foreign Keys:** 7 relationships enforce referential integrity:
- `rooms.hotel_id` ==> `hotels`, `rooms.room_type_id` ==> `room_types`
- `reservations.client_id` ==> `clients`, `reservations.room_id` ==> `rooms`
- `payments.reservation_id` ==> `reservations`
- `reservation_services.reservation_id` ==> `reservations`, `.service_id` ==> `additional_services`

**CHECK Constraints:** `star_rating BETWEEN 1 AND 5`, `check_out_date > check_in_date`, `amount > 0`, status enumerations

**UNIQUE Constraints:** `clients.email`, `room_types.type_name`, `(hotel_id, room_number)`

**Business Trigger:** Auto-calculates `reservations.total_price = base_price × nights` on INSERT/UPDATE

### 2.4 Stored Procedures

**Report 1: Room Occupancy** | Complexity: 5 (3 JOIN + 1 WHERE + 1 GROUP BY)
- Analyzes reservations by hotel and room type since Sep 2024
- Returns: hotel name, city, room type, total reservations, rooms used, avg price

**Report 2: Hotel Profitability** | Complexity: 7 (3 JOIN + 1 LEFT JOIN + 2 WHERE + 1 GROUP BY)
- Calculates revenue per hotel (rooms + services) for last 6 months
- LEFT JOIN preserves reservations without services
- Returns: hotel, revenue breakdown, avg stay duration

**Report 3: Top Clients** | Complexity: 8 (4 JOIN + 1 LEFT JOIN + 2 WHERE + 1 GROUP BY + 1 HAVING)
- Identifies clients with ≥1 reservation AND revenue > $500
- Returns: client name, type, total revenue, services used
- HAVING filters aggregated results (21 clients match criteria)

---

## 3. Application Description

### 3.1 Class Diagram

![alt text](images/class_diagram.png)

### 3.2 Class Structure

**DatabaseConnection** (`database.py`)
- `connect()`: Establishes Oracle connection using oracledb (Thin mode)
- `call_procedure_with_cursor(name)`: Executes stored procedure, returns (columns, rows)
- `disconnect()`: Closes connection

**ReportGenerator** (`reports.py`)
- `generate_room_occupancy_report()`: Calls Report 1, returns DataFrame
- `generate_hotel_profitability_report()`: Calls Report 2, returns DataFrame
- `generate_top_clients_report()`: Calls Report 3, returns DataFrame
- `visualize_*()`: Creates matplotlib charts (bar, pie)
- `export_to_csv/excel()`: Saves reports

**Main** (`main.py`)
- Menu-driven CLI with 11 options
- Orchestrates report generation, visualization, export

### 3.3 Workflow

![alt text](images/workflow_diagram.png)

**State Machine:** IDLE ==> CALLING_PROCEDURE ==> PROCESSING_DATA ==> DISPLAYING ==> (VISUALIZING/EXPORTING) ==> IDLE

### 3.4 Database Connection

**Architecture:** Python (oracledb) ==> Oracle TNS Listener (1521) ==> XEPDB1 Database

**Procedure Call Flow:**
```python
ref_cursor = connection.cursor()
cursor.callproc("get_room_occupancy_report", [ref_cursor])
columns = [desc[0] for desc in ref_cursor.description]
rows = ref_cursor.fetchall()
df = pd.DataFrame(rows, columns=columns)
```

**Critical:** Application calls **ONLY stored procedures** - no direct SQL (security, maintainability).

---

## 4. Installation and Setup

### 4.1 Database Setup
```bash
# Run scripts in order
docker exec -i bdd sqlplus user/password@XEPDB1 < file
# where file is in order:
create_tables.sql # Creates 8 tables, sequences, triggers
populate_data.sql # Inserts 50 clients, 50 reservations
procedures.sql    # Creates 3 reporting procedures
```

### 4.2 Python Setup
```bash
# Navigate to project
cd hotel_booking

# Create virtual environment
python3 -m venv venv
source venv/bin/activate          # Linux/Mac

# Install dependencies
pip install -r requirements.txt   # oracledb, pandas, matplotlib

# Configure database
cd src
cp config.py.example config.py    # Create config from template
nano config.py                    # Edit: DB_USER, DB_PASSWORD, DB_SERVICE

# Run application
python main.py
```

### 4.3 Verification
```bash
# Test connection
python database.py
# Output: "... Hotels in database: 5"

# Generate all reports with charts
python main.py
# Select option 7
```

---

## 5. Screenshots

**Application Interface:**

![alt text](images/main_menu.png)


**Visualizations (Charts):**

![alt text](images/chart_room_occupancy.png)

![alt text](images/chart_hotel_profitability.png)

![alt text](images/chart_top_clients.png)

---

## 6. Conclusions

**Achievements:**
- 8-table normalized database with comprehensive constraints
- 3 complex reports (complexity 5, 7, 8) via stored procedures
- Professional Python application with OOP architecture
- Data visualization with publication-quality charts
- 100% compliance: no SQL in application code

**Business Value:** Provides actionable insights for inventory optimization, revenue analysis, and client retention strategies.

**Technical Skills:** Oracle SQL (triggers, sequences, SYS_REFCURSOR), Python database integration, data analysis (pandas), visualization (matplotlib).

---

## 7. Bibliography

1. Oracle Database SQL Language Reference 21c, Oracle Corporation, 2021  
   https://docs.oracle.com/en/database/oracle/oracle-database/21/sqlrf/

2. python-oracledb Documentation, Oracle Corporation, 2024  
   https://python-oracledb.readthedocs.io/

3. pandas Documentation, pandas development team, 2024  
   https://pandas.pydata.org/docs/

4. Matplotlib Documentation, Matplotlib team, 2024  
   https://matplotlib.org/stable/
