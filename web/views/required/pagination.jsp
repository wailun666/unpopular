<%-- 
    Reusable pagination bar
    Required attributes:
      - currentPage (Integer)
      - totalPages (Integer)
      - pageUrl (String): the base URL for page links, e.g. "category?page="
      - extraParams (String, optional): extra query params, e.g. "&sort=name"
--%>
<style>
    .pagination .page-link {
        color: #000;
        background-color: #fff;
        border-color: #ede7f6;
    }
    
    .pagination .page-item.active .page-link {
        background-color: #ede7f6;
        border-color: #ede7f6;
        color: #000;
    }
    
    .pagination .page-link:hover {
        background-color: #ede7f6;
        border-color: #ede7f6;
        color: #000;
    }
    
    .pagination .page-item.disabled .page-link {
        background-color: #fff;
        border-color: #ede7f6;
    }
</style>
<%
    Integer currentPage = (Integer) request.getAttribute("currentPage");
    Integer totalPages = (Integer) request.getAttribute("totalPages");
    Boolean isPostBack = (Boolean) request.getAttribute("isPostBack");
    String pageUrl = (String) request.getAttribute("pageUrl");
    
    if (currentPage != null && totalPages != null && totalPages > 1) {
%>
<div class="pagination-container mt-4">
    <nav aria-label="Page navigation">
        <ul class="pagination justify-content-center">
            <% if (currentPage > 1) { %>
                <li class="page-item">
                    <% if (Boolean.TRUE.equals(isPostBack)) { %>
                        <form action="product" method="post" style="display: inline;">
                            <input type="hidden" name="page" value="<%= currentPage - 1 %>">
                            <button type="submit" class="page-link">&laquo;</button>
                        </form>
                    <% } else { %>
                        <a class="page-link" href="<%= pageUrl %><%= currentPage - 1 %>">&laquo;</a>
                    <% } %>
                </li>
            <% } %>

            <% for (int i = 1; i <= totalPages; i++) { %>
                <li class="page-item <%= (i == currentPage) ? "active" : "" %>">
                    <% if (Boolean.TRUE.equals(isPostBack)) { %>
                        <form action="product" method="post" style="display: inline;">
                            <input type="hidden" name="page" value="<%= i %>">
                            <button type="submit" class="page-link"><%= i %></button>
                        </form>
                    <% } else { %>
                        <a class="page-link" href="<%= pageUrl %><%= i %>"><%= i %></a>
                    <% } %>
                </li>
            <% } %>

            <% if (currentPage < totalPages) { %>
                <li class="page-item">
                    <% if (Boolean.TRUE.equals(isPostBack)) { %>
                        <form action="product" method="post" style="display: inline;">
                            <input type="hidden" name="page" value="<%= currentPage + 1 %>">
                            <button type="submit" class="page-link">&raquo;</button>
                        </form>
                    <% } else { %>
                        <a class="page-link" href="<%= pageUrl %><%= currentPage + 1 %>">&raquo;</a>
                    <% } %>
                </li>
            <% } %>
        </ul>
    </nav>
</div>
<% } %> 