-- REPORT 1: Room Occupancy by Hotel and Room Type
-- COMPLEXITY: 5 (3 JOIN + 1 WHERE + 1 GROUP BY)
-- Purpose: Show reservation count per hotel and room type in last 3 months
-- Business Value: Identify which room types are most popular per hotel
CREATE OR REPLACE PROCEDURE get_room_occupancy_report(
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        SELECT 
            h.name AS hotel_name,
            h.city,
            rt.type_name,
            COUNT(r.reservation_id) AS total_reservations,
            COUNT(DISTINCT r.room_id) AS rooms_used,
            ROUND(AVG(r.total_price), 2) AS avg_reservation_price
        FROM reservations r
        INNER JOIN rooms rm ON r.room_id = rm.room_id
        INNER JOIN room_types rt ON rm.room_type_id = rt.room_type_id
        INNER JOIN hotels h ON rm.hotel_id = h.hotel_id
        WHERE r.check_in_date >= ADD_MONTHS(SYSDATE, -3)
        GROUP BY h.hotel_id, h.name, h.city, rt.room_type_id, rt.type_name
        ORDER BY total_reservations DESC;
END;
/

-- REPORT 2: Hotel Profitability with Services Revenue Analysis
-- COMPLEXITY: 7 (3 JOIN + 1 LEFT JOIN + 2 WHERE + 1 GROUP BY)
-- Purpose: Calculate total revenue per hotel including room and service revenue
-- Business Value: Compare hotel performance and identify revenue sources
CREATE OR REPLACE PROCEDURE get_hotel_profitability_report(
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        SELECT 
            h.hotel_id,
            h.name AS hotel_name,
            h.city,
            h.star_rating,
            COUNT(DISTINCT r.reservation_id) AS total_reservations,
            SUM(p.amount) AS revenue_from_rooms,
            COALESCE(SUM(rs.total_price), 0) AS revenue_from_services,
            (SUM(p.amount) + COALESCE(SUM(rs.total_price), 0)) AS total_revenue,
            ROUND(AVG(r.check_out_date - r.check_in_date), 1) AS avg_stay_duration,
            ROUND((SUM(p.amount) + COALESCE(SUM(rs.total_price), 0)) / 
                  NULLIF(COUNT(DISTINCT r.reservation_id), 0), 2) AS revenue_per_reservation
        FROM hotels h
        INNER JOIN rooms rm ON h.hotel_id = rm.hotel_id
        INNER JOIN reservations r ON rm.room_id = r.room_id
        INNER JOIN payments p ON r.reservation_id = p.reservation_id
        LEFT JOIN reservation_services rs ON r.reservation_id = rs.reservation_id
        WHERE r.status IN ('CheckedOut', 'CheckedIn')
          AND r.check_in_date >= ADD_MONTHS(SYSDATE, -6)
        GROUP BY h.hotel_id, h.name, h.city, h.star_rating
        ORDER BY total_revenue DESC;
END;
/

-- REPORT 3: Top Clients with Revenue and Service Usage
-- COMPLEXITY: 8 (4 JOIN + 1 LEFT JOIN + 2 WHERE + 1 GROUP BY + 1 HAVING)
-- Purpose: Identify high-value clients with multiple reservations and revenue > 1000
-- Business Value: Target VIP clients for loyalty programs and personalized offers
CREATE OR REPLACE PROCEDURE get_top_clients_report(
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        SELECT 
            c.client_id,
            c.first_name || ' ' || c.last_name AS client_name,
            c.email,
            c.client_type,
            h.city AS preferred_city,
            COUNT(DISTINCT r.reservation_id) AS total_reservations,
            SUM(p.amount) AS total_revenue,
            COUNT(DISTINCT rs.service_id) AS services_used,
            ROUND(AVG(r.check_out_date - r.check_in_date), 1) AS avg_stay_duration
        FROM clients c
        INNER JOIN reservations r ON c.client_id = r.client_id
        INNER JOIN payments p ON r.reservation_id = p.reservation_id
        INNER JOIN rooms rm ON r.room_id = rm.room_id
        INNER JOIN hotels h ON rm.hotel_id = h.hotel_id
        LEFT JOIN reservation_services rs ON r.reservation_id = rs.reservation_id
        WHERE p.status = 'Processed' 
          AND r.status IN ('CheckedOut', 'CheckedIn')
        GROUP BY c.client_id, c.first_name, c.last_name, c.email, c.client_type, h.city
        HAVING COUNT(DISTINCT r.reservation_id) >= 2 AND SUM(p.amount) > 1000
        ORDER BY total_revenue DESC;
END;
/
