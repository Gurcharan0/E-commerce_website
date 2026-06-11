<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.*,java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>BookVault — Discover Books</title>
<link rel="stylesheet" href="css/admin.css">
</head>
<body>

<header class="admin-header">
  <div class="admin-header-brand">
    <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
      <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/>
      <path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/>
    </svg>
    <span>BookVault — Admin Panel</span>
  </div>
  <div class="admin-header-right">
    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
      <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
      <circle cx="12" cy="7" r="4"/>
    </svg>
    Administrator
  </div>
</header>

<div class="admin-body">
  <aside class="admin-sidebar">
    <button class="sidebar-item active" onclick="showTab('tab-all-books', this)">
      <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/>
        <path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/>
      </svg>
      All Books
    </button>
    <button class="sidebar-item" onclick="showTab('tab-add-book', this)">
      <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <line x1="12" y1="5" x2="12" y2="19"/>
        <line x1="5" y1="12" x2="19" y2="12"/>
      </svg>
      Add Book
    </button>
    <button class="sidebar-item" onclick="showTab('tab-delete-book', this)">
      <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <polyline points="3 6 5 6 21 6"/>
        <path d="M19 6l-1 14H6L5 6"/>
        <path d="M10 11v6"/><path d="M14 11v6"/>
        <path d="M9 6V4h6v2"/>
      </svg>
      Delete Book
    </button>
  </aside>

  <main class="admin-main">

    <!-- ALL BOOKS TAB -->
    <div id="tab-all-books" class="tab-pane active">
      <div class="pane-header">
        <h1 class="pane-title">All Books</h1>
        <div class="pane-header-right">
          <button class="btn-add" onclick="showTab('tab-add-book', document.querySelectorAll('.sidebar-item')[1])">
            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
              <line x1="12" y1="5" x2="12" y2="19"/>
              <line x1="5" y1="12" x2="19" y2="12"/>
            </svg>
            + Add Book
          </button>
        </div>
      </div>

      <div class="books-table">
        <table id="books-table">
          <thead>
            <tr>
              <th>Book Cover</th>
              <th>Book Name</th>
              <th>Author</th>
              <th>Category</th>
              <th>Price</th>
            </tr>
          </thead>
          <tbody>
            <%
              List<Map<String, String>> list_of_books = (List<Map<String, String>>) request.getAttribute("list_of_books");
              if (list_of_books != null && !list_of_books.isEmpty()) {
                for (Map<String, String> row : list_of_books) {
            %>
            <tr>
              <td>
                <div class="book-cover-thumb">
                  <img 
					  src="<%=request.getContextPath()%>/image/<%=row.get("img_name")%>"
					  alt="<%=row.get("book_name")%>"
					  width="44" 
					  height="58"
					  style="object-fit:cover; display:block; border-radius:4px;"
					  onerror="this.style.display='none'"
					  >
                </div>
              </td>
              <td class="book-name-cell"><%=row.get("book_name")%></td>
              <td><%=row.get("author")%></td>
              <td><span class="category-badge"><%=row.get("category")%></span></td>
              <td>₹<%=row.get("price")%></td>
            </tr>
            <%
                }
              } else {
            %>
            <tr>
              <td colspan="6">
                <div class="empty-state">
                  <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/>
                    <path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/>
                  </svg>
                  No books found. Add your first book!
                </div>
              </td>
            </tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </div>

    <!-- ADD BOOK TAB -->
    <div id="tab-add-book" class="tab-pane">
      <div class="pane-header">
        <h1 class="pane-title">Add New Book</h1>
      </div>
      <%-- FIX: closing > was doubled as >> — fixed here --%>
      <form action="<%=request.getContextPath()%>/add_book" method="post" enctype="multipart/form-data">
      <div class="form-card">
        <div class="form-group">
          <label class="form-label">Book Title</label>
          <input type="text" name="book_title" class="form-input" placeholder="e.g. The Great Gatsby" required>
        </div>
        <div class="form-group">
          <label class="form-label">Author</label>
          <input type="text" name="book_author" class="form-input" placeholder="e.g. F. Scott Fitzgerald" required>
        </div>
        <div class="form-group">
          <label class="form-label">Category</label>
          <select name="book_category" class="form-input" required>
            <option value="">Select category...</option>
            <option>Fiction</option>
            <option>Fantasy</option>
            <option>Romance</option>
            <option>Sci-Fi</option>
            <option>Horror</option>
            <option>Comics</option>
            <option>Manga</option>
            <option>Novels</option>
          </select>
        </div>
        <div class="form-group">
          <label class="form-label">Price (₹)</label>
          <input type="number" name="book_price" class="form-input" placeholder="0.00" min="0" step="0.01" required>
        </div>
        <div class="form-group">
          <label class="form-label">Book Cover</label>
          <input type="file" id="cover-file-input" name="book_image" accept="image/png,image/jpeg,image/webp,image/gif" style="display:none">
          <div class="upload-zone" id="upload-zone">
            <div id="upload-placeholder">
              <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" style="color:var(--accent-light)">
                <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/>
                <polyline points="17 8 12 3 7 8"/>
                <line x1="12" y1="3" x2="12" y2="15"/>
              </svg>
              Click to upload
              <div style="font-size:11.5px;margin-top:4px;color:var(--muted)">PNG, JPG, WEBP up to 5MB</div>
            </div>
            <div id="upload-preview" style="display:none; flex-direction:column; align-items:center; gap:8px;">
              <img id="preview-img" src="" alt="Cover preview" style="max-height:120px; max-width:100%; border-radius:6px; object-fit:contain; box-shadow:0 2px 8px rgba(0,0,0,.12);">
              <span id="preview-filename" style="font-size:12px; color:var(--muted);"></span>
              <button type="button" id="remove-cover-btn" style="font-size:12px;color:var(--danger);background:none;border:none;cursor:pointer;text-decoration:underline;">Remove</button>
            </div>
          </div>
        </div>
        <div class="form-actions">
          <button type="submit" class="btn-primary">Add Book</button>
          <button type="button" class="btn-outline" onclick="showTab('tab-all-books', document.querySelectorAll('.sidebar-item')[0])">Cancel</button>
        </div>
      </div>
      </form>
    </div>

    <!-- DELETE BOOK TAB -->
    <div id="tab-delete-book" class="tab-pane">
      <div class="pane-header">
        <h1 class="pane-title">Delete Book</h1>
      </div>
      <div class="books-table">
        <table id="books-table">
          <thead>
            <tr>
              <th>Book Cover</th>
              <th>Book Name</th>
              <th>Author</th>
              <th>Category</th>
              <th>Price</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            <%
              List<Map<String, String>> list_of_books_2 = (List<Map<String, String>>) request.getAttribute("list_of_books");
              if (list_of_books_2 != null && !list_of_books_2.isEmpty()) {
                for (Map<String, String> row : list_of_books_2) {
            %>
            <tr>
              <td>
                <div class="book-cover-thumb">
                  <img 
					  src="<%=request.getContextPath()%>/image/<%=row.get("img_name")%>"
					  alt="<%=row.get("book_name")%>"
					  width="44" 
					  height="58"
					  style="object-fit:cover; display:block; border-radius:4px;"
					  onerror="this.style.display='none'">
                </div>
              </td>
              <td class="book-name-cell"><%=row.get("book_name")%></td>
              <td><%=row.get("author")%></td>
              <td><span class="category-badge"><%=row.get("category")%></span></td>
              <td>₹<%=row.get("price")%></td>
              <td>
                <div class="action-btns">
                  <form action="delete_book" method="post" style="margin:0">
                    <input type="hidden" name="book_id" value="<%=row.get("book_id")%>">
                    <button type="submit" class="action-btn del" title="Delete"
                      onclick="return confirm('Delete this book?')">
                      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <polyline points="3 6 5 6 21 6"/>
                        <path d="M19 6l-1 14H6L5 6"/>
                        <path d="M9 6V4h6v2"/>
                      </svg>
                    </button>
                  </form>
                </div>
              </td>
            </tr>
            <%
                }
              } else {
            %>
            <tr>
              <td colspan="6">
                <div class="empty-state">
                  <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/>
                    <path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/>
                  </svg>
                  No books found. Add your first book!
                </div>
              </td>
            </tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </div>

  </main>
</div>

<script src="js/admin.js"></script>
</body>
</html>
