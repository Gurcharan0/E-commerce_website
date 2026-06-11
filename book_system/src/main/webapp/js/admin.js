 /* ── Tab switching ── */
 function showTab(tabId, btn) {
   document.querySelectorAll('.tab-pane').forEach(function(p) { p.classList.remove('active'); });
   document.querySelectorAll('.sidebar-item').forEach(function(b) { b.classList.remove('active'); });
   document.getElementById(tabId).classList.add('active');
   btn.classList.add('active');
 }

 /* ── Cover upload logic ── */
 const fileInput   = document.getElementById('cover-file-input');
 const uploadZone  = document.getElementById('upload-zone');
 const placeholder = document.getElementById('upload-placeholder');
 const previewWrap = document.getElementById('upload-preview');
 const previewImg  = document.getElementById('preview-img');
 const previewName = document.getElementById('preview-filename');
 const removeBtn   = document.getElementById('remove-cover-btn');

 /* Click zone → open file picker */
 uploadZone.addEventListener('click', function(e) {
   if (e.target === removeBtn) return;
   fileInput.click();
 });

 /* File chosen via picker */
 fileInput.addEventListener('change', function() {
   if (fileInput.files && fileInput.files[0]) handleFile(fileInput.files[0]);
 });

 /* Drag & drop */
 uploadZone.addEventListener('dragover', function(e) {
   e.preventDefault();
   uploadZone.style.borderColor = 'var(--accent)';
   uploadZone.style.background  = 'var(--accent-pale)';
 });
 uploadZone.addEventListener('dragleave', function() {
   uploadZone.style.borderColor = '';
   uploadZone.style.background  = '';
 });
 uploadZone.addEventListener('drop', function(e) {
   e.preventDefault();
   uploadZone.style.borderColor = '';
   uploadZone.style.background  = '';
   var file = e.dataTransfer.files && e.dataTransfer.files[0];
   if (file && file.type.startsWith('image/')) handleFile(file);
 });

 /* Remove image */
 removeBtn.addEventListener('click', function(e) {
   e.stopPropagation();
   clearPreview();
 });

 function handleFile(file) {
   if (file.size > 5 * 1024 * 1024) { alert('File too large. Max 5 MB.'); return; }
   var reader = new FileReader();
   reader.onload = function(ev) {
     previewImg.src          = ev.target.result;
     previewName.textContent = file.name;
     placeholder.style.display = 'none';
     previewWrap.style.display = 'flex';
   };
   reader.readAsDataURL(file);
 }

 function clearPreview() {
   fileInput.value           = '';
   previewImg.src            = '';
   previewName.textContent   = '';
   previewWrap.style.display = 'none';
   placeholder.style.display = 'block';
 }