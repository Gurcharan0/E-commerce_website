function doSearch() {
  var input = document.getElementById('searchInput');
  var q = input ? input.value.toLowerCase().trim() : '';
  var rows = document.querySelectorAll('#tableBody tr');
  var any  = false;
 
  rows.forEach(function (r) {
    var title  = (r.dataset.title  || '').toLowerCase();
    var author = (r.dataset.author || '').toLowerCase();
    var match  = !q || title.includes(q) || author.includes(q);
    r.classList.toggle('row-hidden', !match);
    if (match) any = true;
  });
 
  var noResults = document.getElementById('noResults');
  if (noResults) noResults.style.display = any ? 'none' : 'block';
}
 
/* ── Open / Close cart panel ── */
function openCart() {
  document.getElementById('cartOverlay').classList.add('open');
}
function closeCart() {
  document.getElementById('cartOverlay').classList.remove('open');
}
 
/* ── Toast (used optionally by server redirect with ?msg=...) ── */
function showToast(msg) {
  var t = document.getElementById('toast');
  if (!t) return;
  t.innerHTML = msg;
  t.classList.add('show');
  setTimeout(function () { t.classList.remove('show'); }, 2800);
}
 
/* ── Show toast if server redirected with ?toast=... param ── */
(function () {
  var params = new URLSearchParams(window.location.search);
  var msg = params.get('toast');
  if (msg) showToast(decodeURIComponent(msg));
})();
 