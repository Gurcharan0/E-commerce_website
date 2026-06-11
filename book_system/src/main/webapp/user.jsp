<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.sql.*,java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>BookVault — Discover Books</title>
<link rel="stylesheet" href="css/user.css">
</head>
<body>
 
<!-- ═══ HEADER ═══ -->
<header>
  <div class="logo">📖 Page<span>Turn</span></div>
  <div class="header-right">
    <span>Free shipping over ₹499</span>
    <button class="cart-btn" onclick="openCart()">
      🛒 Cart <span class="cart-count" id="cartCount">0</span>
    </button>
  </div>
</header>
 
<!-- ═══ HERO ═══ -->
<div class="hero">
  <h1>Your next great read<br><em>starts here.</em></h1>
  <p>Curated books across every genre — fiction, non-fiction, self-help, and more. Delivered to your door.</p>
  <div class="hero-stats">
    <div class="stat"><div class="stat-num">200+</div><div class="stat-label">Titles</div></div>
    <div class="stat"><div class="stat-num">12</div><div class="stat-label">Genres</div></div>
    <div class="stat"><div class="stat-num">₹99</div><div class="stat-label">Starting at</div></div>
  </div>
</div>
 
<!-- ═══ MAIN ═══ -->
<main>
  <div class="controls">
    <div class="search-box">
      🔍
      <input type="text" id="searchInput" placeholder="Search by title or author…" onkeydown="if(event.key==='Enter') doSearch()"/>
    </div>
    <button class="search-btn" onclick="doSearch()">🔎 Search</button>
    
  </div>
 
  <div class="table-container">
    <table id="bookTable">
      <thead>
        <tr>
          <th>Book</th>
          <th>Genre</th>
          
          <th>Price</th>
          
          <th>Action</th>
        </tr>
      </thead>
      <%
              List<Map<String, String>> list_of_books = (List<Map<String, String>>) request.getAttribute("list_of_books");
              if (list_of_books != null && !list_of_books.isEmpty()) {
                for (Map<String, String> row : list_of_books) {
            %>
      <tbody id="tableBody">
 
        <tr data-id="1" data-title="The Alchemist" data-author="Paulo Coelho" data-price="199" data-rating="4.7" data-stock="in">
          <td><div class="book-info"><div class="book-cover" style="background:#e8f4fd"><img 
					  src="<%=request.getContextPath()%>/image/<%=row.get("img_name")%>"
					  alt="<%=row.get("book_name")%>"
					  width="44" 
					  height="58"
					  style="object-fit:cover; display:block; border-radius:4px;"
					  onerror="this.style.display='none'"
					  ></div><div>
					  <div class="book-title"><%=row.get("book_name")%></div>
					  <div class="book-author"><%=row.get("author")%></div></div></div>
					  </td>
          <td><span class="genre-tag" style="background:#e8f4fd;color:#2980b9"><%=row.get("category")%></span></td>
          <td><span class="price">₹<%=row.get("price")%></span></td>
          
          <td>
          <form action="add_cart" method="post">
          <input type="hidden" name="book_id" value="<%=row.get("book_id")%>">
          <button class="add-btn">Add to Cart</button>
           </form>
          </td>
         
        </tr>
 
        
 
      </tbody>
      <%}} %>
    </table>
    <div class="no-results" id="noResults" style="display:none">📭 No books found. Try a different search.</div>
  </div>
</main>
 
<!-- ═══ CART OVERLAY ═══ -->
<div class="overlay" id="cartOverlay" onclick="if(event.target===this)closeCart()">
  <div class="cart-panel">
    <h2>Your Cart <button class="close-cart" onclick="closeCart()">✕</button></h2>

    <%
      List<Map<String, String>> list_of_cart = (List<Map<String, String>>) request.getAttribute("list_of_cart");
      boolean hasCart = (list_of_cart != null && !list_of_cart.isEmpty());
      int    cartCount = 0;
      double cartTotal = 0;
      if (hasCart) {
        for (Map<String, String> c : list_of_cart) {
          cartCount++;
          try { cartTotal += Double.parseDouble(c.get("price")); } catch(Exception e){}
        }
      }
    %>
 
    <!-- Empty state: only show when cart is empty -->
    <div class="cart-empty" id="cartEmpty" <%=hasCart ? "style='display:none'" : ""%>>📦<p>Your cart is empty.</p></div>
 
    <!-- Cart table: only show when cart has items -->
    <table class="cart-table" id="cartTable" <%=hasCart ? "" : "style='display:none'"%>>
      <thead>
        <tr>
          <th></th>
          <th>Book</th>
          <th>Price</th>
          <th>Remove</th>
        </tr>
      </thead>
      <tbody>
        <% if (hasCart) {
             for (Map<String, String> row : list_of_cart) { %>
        <tr id="ci-<%=row.get("book_id")%>" data-price="<%=row.get("price")%>">
          <td class="cart-item-cover"><div class="book-cover" style="background:#e8f4fd"><img 
            src="<%=request.getContextPath()%>/image/<%=row.get("img_name")%>"
            alt="<%=row.get("book_name")%>"
            width="44" height="58"
            style="object-fit:cover; display:block; border-radius:4px;"
            onerror="this.style.display='none'"></div></td>
          <td><div class="cart-item-title"><%=row.get("book_name")%></div><div class="cart-item-author"><%=row.get("author")%></div></td>
          <td class="cart-item-price">₹<%=row.get("price")%></td>
          <td>
            <form action="remove_cart" method="post" style="margin:0">
              <input type="hidden" name="book_id" value="<%=row.get("book_id")%>">
              <button class="cart-item-remove" type="submit">✕</button>
            </form>
          </td>
        </tr>
        <% } } %>
      </tbody>
    </table>
 
    <!-- Cart footer: total + checkout — in HTML, shown/hidden via class -->
    <div class="cart-footer" id="cartFooter">
      <div class="cart-total">
        <span class="cart-total-label">Total (<span id="cartItemCount">0</span> item<span id="cartItemPlural">s</span>)</span>
        <span class="cart-total-price">₹<span id="cartTotalPrice">0</span></span>
      </div>
      <button class="checkout-btn" onclick="checkout()">Proceed to Checkout →</button>
    </div>
 
  </div>
</div>

<!-- Toast -->
<div class="toast" id="toast"></div>

<script src="js/user.js"></script>
</body>
</html>
