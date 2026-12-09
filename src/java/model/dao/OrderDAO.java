package model.dao;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import java.util.ArrayList;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import jakarta.persistence.Query;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.time.ZoneId;
import java.util.Calendar;
import java.util.Comparator;
import java.util.Date;
import model.entity.Customer;
import model.entity.OrderDetails;
import model.entity.Orders;
import model.entity.Product;
import model.entity.Rating;

import java.util.HashMap;
import java.util.Map;
import java.util.stream.Collectors;

@Stateless
public class OrderDAO {

    @PersistenceContext
    private EntityManager em;

    private static final DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");

    public List<Orders> findOrdersByCriteria(String customerName, String paymentMethod, String status,
            String remark, String startDate, String endDate) {
        String jpqlStr = "SELECT o FROM Orders o JOIN o.customerId c WHERE"
                + " c.name LIKE :customerName"
                + " AND o.paymentMethod LIKE :paymentMethod"
                + " AND o.remark LIKE :remark";

        if (status != null && !status.isEmpty()) {
            jpqlStr += " AND o.status = :status";
        }
        if (startDate != null && !startDate.isEmpty()) {
            jpqlStr += " AND o.createdAt >= :startDate";
        }
        if (endDate != null && !endDate.isEmpty()) {
            jpqlStr += " AND o.createdAt <= :endDate";
        }

        jpqlStr += " ORDER BY o.createdAt DESC";

        TypedQuery<Orders> query = em.createQuery(jpqlStr, Orders.class);

        query.setParameter("customerName", customerName != null ? "%" + customerName + "%" : "%");
        query.setParameter("paymentMethod", paymentMethod != null ? "%" + paymentMethod + "%" : "%");
        query.setParameter("remark", remark != null ? "%" + remark + "%" : "%");

        if (status != null && !status.isEmpty()) {
            query.setParameter("status", status);
        }
        if (startDate != null && !startDate.isEmpty()) {
            try {
                LocalDate localDate = LocalDate.parse(startDate, formatter);
                query.setParameter("startDate", java.sql.Date.valueOf(localDate));
            } catch (Exception e) {
                System.err.println("Error parsing start date: " + e.getMessage());
            }
        }
        if (endDate != null && !endDate.isEmpty()) {
            try {
                LocalDate localDate = LocalDate.parse(endDate, formatter);
                query.setParameter("endDate", java.sql.Date.valueOf(localDate));
            } catch (Exception e) {
                System.err.println("Error parsing end date: " + e.getMessage());
            }
        }

        return query.getResultList();
    }

    public Orders getOrderById(int orderId) {
        return em.find(Orders.class, orderId);
    }

    public Customer getCustomerById(int customerId) {
        return em.find(Customer.class, customerId);
    }

    public List<Orders> getOrdersByCustomerId(int customerId) {
        String jpql = "SELECT o FROM Orders o WHERE o.customerId.customerId = :customerId ORDER BY o.createdAt DESC";
        return em.createQuery(jpql, Orders.class)
                .setParameter("customerId", customerId)
                .getResultList();
    }

    public List<OrderDetails> getOrderDetailsByOrderId(int orderId) {
        try {
            return em.createNamedQuery("OrderDetails.findbyOrderId", OrderDetails.class)
                    .setParameter("orderId", orderId)
                    .getResultList();
        } catch (NoResultException e) {
            return null;
        }
    }

    public void addOrder(Orders order) {
        try {
            em.persist(order);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void cancelOrder(int orderId) {
        try {
            Orders order = em.find(Orders.class, orderId);
            if (order != null) {
                order.setStatus("Cancelled");
                em.merge(order);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void editOrder(Orders order) {
        try {
            em.merge(order);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void editOrderDetails(OrderDetails orderDetails) {
        try {
            em.merge(orderDetails);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public Product getProductById(int productId) {
        return em.find(Product.class, productId);
    }

    public void deleteOrderDetail(int orderDetailId) {
        try {
            OrderDetails detail = em.find(OrderDetails.class, orderDetailId);
            if (detail != null) {
                em.remove(detail);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void addOrderDetail(OrderDetails detail) {
        try {
            em.persist(detail);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public int getLatestOrderId() {
        try {
            Query query = em.createQuery("SELECT MAX(o.orderId) FROM Orders o");
            Integer maxId = (Integer) query.getSingleResult();
            return maxId != null ? maxId : 0;
        } catch (Exception e) {
            return 0;
        }
    }

    public Map<String, Object> getRatingByOrderDetailId(int orderDetailId) {
        try {
            OrderDetails orderDetails = em.find(OrderDetails.class, orderDetailId);
            if (orderDetails == null) {
                return null;
            }

            String jpql = "SELECT r FROM Rating r WHERE r.orderDetailsId = :orderDetails AND r.trash = false";
            TypedQuery<Rating> query = em.createQuery(jpql, Rating.class);
            query.setParameter("orderDetails", orderDetails);

            Rating rating = query.getSingleResult();

            if (rating != null) {
                Map<String, Object> ratingInfo = new HashMap<>();
                ratingInfo.put("rating_id", rating.getRatingId());
                ratingInfo.put("order_details_id", orderDetailId);
                ratingInfo.put("rating", rating.getRating());
                ratingInfo.put("comment", rating.getComment());

                return ratingInfo;
            }

            return null;
        } catch (NoResultException ex) {
            return null;
        } catch (Exception ex) {
            System.out.println("Error getting rating: " + ex.getMessage());
            return null;
        }
    }

    public OrderDetails getOrderDetailsById(int id) {
        try {
            return em.find(OrderDetails.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public Product getBestSellingProductOfCurrentMonth() {
        try {
            LocalDate now = LocalDate.now();
            LocalDate firstDay = now.minusMonths(1).withDayOfMonth(1);
            LocalDate lastDay = now.withDayOfMonth(now.lengthOfMonth());

            String jpql = "SELECT od.productId FROM OrderDetails od "
                    + "JOIN od.orderId o "
                    + "JOIN od.productId p "
                    + "JOIN p.productCategoryId c "
                    + "WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate "
                    + "AND c.parentId.categoryId = 7 "
                    + "AND o.status != 'Cancelled' "
                    + "GROUP BY od.productId "
                    + "ORDER BY SUM(od.quantity) DESC";

            List<Product> result = em.createQuery(jpql, Product.class)
                    .setParameter("startDate", java.sql.Date.valueOf(firstDay))
                    .setParameter("endDate", java.sql.Date.valueOf(lastDay))
                    .setMaxResults(1)
                    .getResultList();
            
            System.out.println("here " + result);

            return result.isEmpty() ? null : result.get(0);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public long countOrdersByDateRange(Date start, Date end) {
        String jpql = "SELECT COUNT(o) FROM Orders o WHERE o.createdAt BETWEEN :start AND :end";
        return em.createQuery(jpql, Long.class)
                .setParameter("start", start)
                .setParameter("end", end)
                .getSingleResult();
    }

    public List<Object[]> getSalesByCategory(Date start, Date end) {
        String jpql = "SELECT c.categoryName, SUM(od.quantity * p.productPrice) "
                + "FROM OrderDetails od "
                + "JOIN od.productId p "
                + "JOIN p.productCategoryId c "
                + "JOIN od.orderId o "
                + "WHERE o.createdAt BETWEEN :start AND :end "
                + "AND o.status != 'Cancelled'"
                + "GROUP BY c.categoryName";
        return em.createQuery(jpql, Object[].class)
                .setParameter("start", start)
                .setParameter("end", end)
                .getResultList();
    }

    public List<Object[]> getTopSellingCategoriesOfCurrentMonth(int limit) {
        try {
            LocalDate now = LocalDate.now();
            LocalDate firstDay = now.minusMonths(1).withDayOfMonth(1);
            LocalDate lastDay = now.withDayOfMonth(now.lengthOfMonth());

            String jpql = "SELECT c.categoryId, c.categoryName, SUM(od.quantity) as totalSold "
                    + "FROM OrderDetails od "
                    + "JOIN od.productId p "
                    + "JOIN p.productCategoryId c "
                    + "JOIN od.orderId o "
                    + "WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate "
                    + "AND c.parentId.categoryId = 7 "
                    + "AND o.status != 'Cancelled'"
                    + "GROUP BY c.categoryId, c.categoryName "
                    + "ORDER BY totalSold DESC";

            return em.createQuery(jpql, Object[].class)
                    .setParameter("startDate", java.sql.Date.valueOf(firstDay))
                    .setParameter("endDate", java.sql.Date.valueOf(lastDay))
                    .setMaxResults(limit)
                    .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    public List<Product> getBestSellingProductsOfCategoriesCurrentMonth(List<Integer> categoryIds, int limit) {
        if (categoryIds == null || categoryIds.isEmpty()) {
            return new ArrayList<>();
        }
        try {
            LocalDate now = LocalDate.now();          
            LocalDate firstDay = now.minusMonths(1).withDayOfMonth(1);
            LocalDate lastDay = now.withDayOfMonth(now.lengthOfMonth());

            String jpql = "SELECT od.productId "
                    + "FROM OrderDetails od "
                    + "JOIN od.productId p "
                    + "JOIN p.productCategoryId c "
                    + "JOIN od.orderId o "
                    + "WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate "
                    + "AND c.categoryId IN :categoryIds "
                    + "AND o.status != 'Cancelled'"
                    + "GROUP BY od.productId "
                    + "ORDER BY SUM(od.quantity) DESC";

            return em.createQuery(jpql, Product.class)
                    .setParameter("startDate", java.sql.Date.valueOf(firstDay))
                    .setParameter("endDate", java.sql.Date.valueOf(lastDay))
                    .setParameter("categoryIds", categoryIds)
                    .setMaxResults(limit)
                    .getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    public long countCancelledOrdersByDateRange(Date start, Date end) {
        String jpql = "SELECT COUNT(o) FROM Orders o WHERE o.createdAt BETWEEN :start AND :end AND o.status = 'Cancelled'";
        return em.createQuery(jpql, Long.class)
                .setParameter("start", start)
                .setParameter("end", end)
                .getSingleResult();
    }
//for report usage

    private Date[] getDateRange(String dateStr, String type) throws Exception {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Calendar cal = Calendar.getInstance();

        switch (type) {
            case "daily":
                Date date = sdf.parse(dateStr);
                cal.setTime(date);
                cal.set(Calendar.HOUR_OF_DAY, 0);
                cal.set(Calendar.MINUTE, 0);
                cal.set(Calendar.SECOND, 0);
                cal.set(Calendar.MILLISECOND, 0);
                Date startDate = cal.getTime();

                cal.set(Calendar.HOUR_OF_DAY, 23);
                cal.set(Calendar.MINUTE, 59);
                cal.set(Calendar.SECOND, 59);
                cal.set(Calendar.MILLISECOND, 999);
                Date endDate = cal.getTime();

                return new Date[]{startDate, endDate};

            case "monthly":
                if (dateStr.matches("\\d{4}-\\d{2}")) {
                    sdf = new SimpleDateFormat("yyyy-MM");
                    date = sdf.parse(dateStr);
                } else if (dateStr.matches("\\d{4}-\\d{2}-\\d{2}")) {
                    date = sdf.parse(dateStr);
                } else if (dateStr.matches("\\d{4}")) {
                    dateStr = dateStr + "-01";
                    sdf = new SimpleDateFormat("yyyy-MM");
                    date = sdf.parse(dateStr);
                } else {
                    throw new IllegalArgumentException("Invalid month format: " + dateStr);
                }

                cal.setTime(date);

                cal.set(Calendar.DAY_OF_MONTH, 1);
                cal.set(Calendar.HOUR_OF_DAY, 0);
                cal.set(Calendar.MINUTE, 0);
                cal.set(Calendar.SECOND, 0);
                cal.set(Calendar.MILLISECOND, 0);
                startDate = cal.getTime();

                cal.set(Calendar.DAY_OF_MONTH, cal.getActualMaximum(Calendar.DAY_OF_MONTH));
                cal.set(Calendar.HOUR_OF_DAY, 23);
                cal.set(Calendar.MINUTE, 59);
                cal.set(Calendar.SECOND, 59);
                cal.set(Calendar.MILLISECOND, 999);
                endDate = cal.getTime();

                return new Date[]{startDate, endDate};

            case "yearly":
                int year;

                if (dateStr.matches("\\d{4}")) {
                    year = Integer.parseInt(dateStr);
                } else if (dateStr.matches("\\d{4}-\\d{2}")) {
                    year = Integer.parseInt(dateStr.substring(0, 4));
                } else if (dateStr.matches("\\d{4}-\\d{2}-\\d{2}")) {
                    date = sdf.parse(dateStr);
                    cal.setTime(date);
                    year = cal.get(Calendar.YEAR);
                } else {
                    throw new IllegalArgumentException("Invalid year format: " + dateStr);
                }

                cal = Calendar.getInstance();
                cal.set(Calendar.YEAR, year);

                cal.set(Calendar.MONTH, Calendar.JANUARY);
                cal.set(Calendar.DAY_OF_MONTH, 1);
                cal.set(Calendar.HOUR_OF_DAY, 0);
                cal.set(Calendar.MINUTE, 0);
                cal.set(Calendar.SECOND, 0);
                cal.set(Calendar.MILLISECOND, 0);
                startDate = cal.getTime();

                cal.set(Calendar.MONTH, Calendar.DECEMBER);
                cal.set(Calendar.DAY_OF_MONTH, 31);
                cal.set(Calendar.HOUR_OF_DAY, 23);
                cal.set(Calendar.MINUTE, 59);
                cal.set(Calendar.SECOND, 59);
                cal.set(Calendar.MILLISECOND, 999);
                endDate = cal.getTime();

                return new Date[]{startDate, endDate};

            default:
                throw new IllegalArgumentException("Invalid date range type");
        }
    }

    private static class ProductStats {

        private final String productName;
        private int totalQuantity;
        private BigDecimal totalRevenue;

        public ProductStats(String productName) {
            this.productName = productName;
            this.totalQuantity = 0;
            this.totalRevenue = BigDecimal.ZERO;
        }

        public void addSale(int quantity, BigDecimal revenue) {
            this.totalQuantity += quantity;
            this.totalRevenue = this.totalRevenue.add(revenue);
        }

        public String getProductName() {
            return productName;
        }

        public int getTotalQuantity() {
            return totalQuantity;
        }

        public BigDecimal getTotalRevenue() {
            return totalRevenue;
        }

        public Map<String, Object> toMap() {
            Map<String, Object> map = new HashMap<>();
            map.put("productName", productName);
            map.put("totalQuantity", totalQuantity);
            map.put("totalRevenue", totalRevenue);
            return map;
        }
    }

    public Map<String, Object> getDailySalesStatsByDateRange(String fromDate, String toDate) {
        Map<String, Object> stats = new HashMap<>();

        try {
            Date[] fromRange = getDateRange(fromDate, "daily");
            Date[] toRange = getDateRange(toDate, "daily");

            Date startDate = fromRange[0];
            Date endDate = toRange[1];

            List<Orders> orders = em.createQuery(
                    "SELECT o FROM Orders o WHERE o.createdAt BETWEEN :startDate AND :endDate AND o.status != :status ORDER BY o.createdAt",
                    Orders.class)
                    .setParameter("startDate", startDate)
                    .setParameter("endDate", endDate)
                    .setParameter("status", "Cancelled")
                    .getResultList();

            BigDecimal totalRevenue = BigDecimal.ZERO;
            for (Orders o : orders) {
                totalRevenue = totalRevenue.add(o.getTotalAmount());
            }
            stats.put("orderCount", orders.size());
            stats.put("totalRevenue", totalRevenue);

            SimpleDateFormat dayFormatter = new SimpleDateFormat("yyyy-MM-dd");
            Map<String, BigDecimal> dailyStats = new HashMap<>();

            for (Orders order : orders) {
                String dayKey = dayFormatter.format(order.getCreatedAt());
                dailyStats.merge(dayKey,
                        order.getTotalAmount(),
                        BigDecimal::add);
            }

            stats.put("dailyRevenue", dailyStats);

            stats.put("startDate", fromDate);
            stats.put("endDate", toDate);

        } catch (Exception e) {
            e.printStackTrace();
            stats.put("error", e.getMessage());
        }

        return stats;
    }

    public Map<String, Object> getMonthlySalesStatsByDateRange(String fromMonth, String toMonth) {
        Map<String, Object> stats = new HashMap<>();

        try {
            Date[] fromRange = getDateRange(fromMonth, "monthly");
            Date[] toRange = getDateRange(toMonth, "monthly");

            Date startDate = fromRange[0];
            Date endDate = toRange[1];

            List<Orders> orders = em.createQuery(
                    "SELECT o FROM Orders o WHERE o.createdAt BETWEEN :startDate AND :endDate AND o.status != :status ORDER BY o.createdAt",
                    Orders.class)
                    .setParameter("startDate", startDate)
                    .setParameter("endDate", endDate)
                    .setParameter("status", "Cancelled")
                    .getResultList();

            BigDecimal totalRevenue = BigDecimal.ZERO;
            for (Orders o : orders) {
                totalRevenue = totalRevenue.add(o.getTotalAmount());
            }

            stats.put("orderCount", orders.size());
            stats.put("totalRevenue", totalRevenue);

            Map<String, BigDecimal> monthlyStats = new HashMap<>();

            for (Orders order : orders) {
                LocalDate orderDate = order.getCreatedAt().toInstant()
                        .atZone(ZoneId.systemDefault())
                        .toLocalDate();

                String monthKey = orderDate.format(DateTimeFormatter.ofPattern("MMMM yyyy"));

                monthlyStats.merge(monthKey,
                        order.getTotalAmount(),
                        BigDecimal::add);
            }

            stats.put("monthlyRevenue", monthlyStats);
            stats.put("dailyRevenue", monthlyStats);
            stats.put("startDate", fromMonth);
            stats.put("endDate", toMonth);

        } catch (Exception e) {
            e.printStackTrace();
            stats.put("error", e.getMessage());
        }

        return stats;
    }

    public Map<String, Object> getYearlySalesStatsByDateRange(String fromYear, String toYear) {
        Map<String, Object> stats = new HashMap<>();

        try {
            Date[] fromRange = getDateRange(fromYear, "yearly");
            Date[] toRange = getDateRange(toYear, "yearly");

            Date startDate = fromRange[0];
            Date endDate = toRange[1];

            List<Orders> orders = em.createQuery(
                    "SELECT o FROM Orders o WHERE o.createdAt BETWEEN :startDate AND :endDate AND o.status != :status ORDER BY o.createdAt",
                    Orders.class)
                    .setParameter("startDate", startDate)
                    .setParameter("endDate", endDate)
                    .setParameter("status", "Cancelled")
                    .getResultList();

            BigDecimal totalRevenue = BigDecimal.ZERO;
            for (Orders o : orders) {
                totalRevenue = totalRevenue.add(o.getTotalAmount());
            }

            stats.put("orderCount", orders.size());
            stats.put("totalRevenue", totalRevenue);

            Map<String, BigDecimal> yearlyStats = new HashMap<>();

            for (Orders order : orders) {
                LocalDate orderDate = order.getCreatedAt().toInstant()
                        .atZone(ZoneId.systemDefault())
                        .toLocalDate();

                String yearKey = String.valueOf(orderDate.getYear());

                yearlyStats.merge(yearKey,
                        order.getTotalAmount(),
                        BigDecimal::add);
            }

            stats.put("yearlyRevenue", yearlyStats);
            stats.put("dailyRevenue", yearlyStats);
            stats.put("startDate", fromYear);
            stats.put("endDate", toYear);

        } catch (Exception e) {
            e.printStackTrace();
            stats.put("error", e.getMessage());
        }

        return stats;
    }

    public List<Map<String, Object>> getTop10ProductsByDateRange(String fromDate, String toDate) {
        try {
            Date[] fromRange = getDateRange(fromDate, "daily");
            Date[] toRange = getDateRange(toDate, "daily")  ;
            Date startDate = fromRange[0];
            Date endDate = toRange[1];

            List<OrderDetails> orderDetails = em.createQuery(
                    "SELECT od FROM OrderDetails od JOIN od.orderId o WHERE o.createdAt BETWEEN :startDate AND :endDate AND o.status !=:status",
                    OrderDetails.class)
                    .setParameter("startDate", startDate)
                    .setParameter("endDate", endDate)
                    .setParameter("status", "Cancelled")
                    .getResultList();

            Map<Product, ProductStats> productStatsMap = new HashMap<>();

            for (OrderDetails detail : orderDetails) {
                Product product = detail.getProductId();
                ProductStats stats = productStatsMap.computeIfAbsent(
                        product,
                        k -> new ProductStats(product.getProductName())
                );

                stats.addSale(detail.getQuantity(),
                        product.getProductPrice().multiply(new BigDecimal(detail.getQuantity())));
            }

            List<Map<String, Object>> result = productStatsMap.values().stream()
                    .sorted(Comparator.comparing(ProductStats::getTotalQuantity).reversed())
                    .limit(10)
                    .map(ProductStats::toMap)
                    .collect(Collectors.toList());

            for (Map<String, Object> product : result) {
                product.put("startDate", fromDate);
                product.put("endDate", toDate);
            }

            return result;

        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

}
