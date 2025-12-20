# Oracle Database Connection Settings
DB_USER = "your_username"        # Replace with your Oracle username
DB_PASSWORD = "your_password"    # Replace with your Oracle password
DB_HOST = "localhost"            # Oracle server host
DB_PORT = "1521"                 # Oracle listener port (default: 1521)
DB_SERVICE = "XEPDB1"            # Oracle service name (for XE: XEPDB1, for others: ORCL, etc.)

# Construct DSN (Data Source Name)
DB_DSN = f"{DB_HOST}:{DB_PORT}/{DB_SERVICE}"

# Full connection string
CONNECTION_STRING = f"{DB_USER}/{DB_PASSWORD}@{DB_DSN}"

# Display settings
def print_config():
    print("Database Configuration:")
    print(f"  Host: {DB_HOST}")
    print(f"  Port: {DB_PORT}")
    print(f"  Service: {DB_SERVICE}")
    print(f"  User: {DB_USER}")
    print(f"  DSN: {DB_DSN}")
