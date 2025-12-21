-- REPORT 1: Room Occupancy by Hotel and Room Type after date
-- COMPLEXITY: 5 (3 JOIN + 1 WHERE + 1 GROUP BY)
CREATE OR REPLACE PROCEDURE get_room_occupancy_report(
    p_cursor OUT SYS_REFCURSOR
)
IS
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
        WHERE r.check_in_date >= TO_DATE('2024-09-01', 'YYYY-MM-DD')
        GROUP BY h.hotel_id, h.name, h.city, rt.room_type_id, rt.type_name
        ORDER BY total_reservations DESC;
END get_room_occupancy_report;
/

-- REPORT 2: Hotel Profitability with Services Revenue Analysis
-- COMPLEXITY: 7 (3 JOIN + 1 LEFT JOIN + 2 WHERE + 1 GROUP BY)
CREATE OR REPLACE PROCEDURE get_hotel_profitability_report(
    p_cursor OUT SYS_REFCURSOR
)
IS
BEGIN
    OPEN p_cursor FOR
        SELECT 
            h.hotel_id,
            h.name AS hotel_name,
            h.city,
            h.star_rating,
            COUNT(DISTINCT r.reservation_id) AS total_reservations,
            SUM(p.amount) AS revenue_from_rooms,
            NVL(SUM(rs.total_price), 0) AS revenue_from_services,
            (SUM(p.amount) + NVL(SUM(rs.total_price), 0)) AS total_revenue,
            ROUND(AVG(r.check_out_date - r.check_in_date), 1) AS avg_stay_duration,
            ROUND((SUM(p.amount) + NVL(SUM(rs.total_price), 0)) / 
                  NULLIF(COUNT(DISTINCT r.reservation_id), 0), 2) AS revenue_per_reservation
        FROM hotels h
        INNER JOIN rooms rm ON h.hotel_id = rm.hotel_id
        INNER JOIN reservations r ON rm.room_id = r.room_id
        INNER JOIN payments p ON r.reservation_id = p.reservation_id
        LEFT JOIN reservation_services rs ON r.reservation_id = rs.reservation_id
        WHERE r.status IN ('CheckedOut', 'CheckedIn')
          AND r.check_in_date >= TO_DATE('2024-09-01', 'YYYY-MM-DD')
        GROUP BY h.hotel_id, h.name, h.city, h.star_rating
        ORDER BY total_revenue DESC;
END get_hotel_profitability_report;
/

-- REPORT 3: Top Clients with Revenue and Service Usage
-- COMPLEXITY: 8 (4 JOIN + 1 LEFT JOIN + 2 WHERE + 1 GROUP BY + 1 HAVING)
CREATE OR REPLACE PROCEDURE get_top_clients_report(
    p_cursor OUT SYS_REFCURSOR
)
IS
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
        HAVING COUNT(DISTINCT r.reservation_id) >= 1 AND SUM(p.amount) > 500
        ORDER BY total_revenue DESC;
END get_top_clients_report;
/
