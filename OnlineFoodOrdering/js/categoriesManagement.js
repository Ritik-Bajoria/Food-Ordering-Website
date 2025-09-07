// CategoriesManagement.js
function openModal() {
    document.getElementById('addModal').style.display = 'block';
    document.body.classList.add('modal-open');
}

function closeModal() {
    document.getElementById('addModal').style.display = 'none';
    document.body.classList.remove('modal-open');
}

function openEditModal(id, name, description) {
    document.getElementById('editModal').style.display = 'block';
    document.querySelector("[id$='hfCategoryId']").value = parseInt(id);
    document.getElementById('<%= txtEditCategoryName.ClientID %>').value = name;
    document.getElementById('<%= txtEditDescription.ClientID %>').value = description;
    document.body.classList.add('modal-open');
}

function closeEditModal() {
    document.getElementById('editModal').style.display = 'none';
    document.body.classList.remove('modal-open');
}

function confirmDelete(id) {
    Swal.fire({
        title: 'Are you sure?',
        text: "You won't be able to revert this!",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#007bff',
        cancelButtonColor: '#6c757d',
        confirmButtonText: 'Yes, delete it!'
    }).then((result) => {
        if (result.isConfirmed) {
            __doPostBack('DeleteCategory', id);
        }
    })
}

// Close modals on outside click
document.addEventListener('click', function (e) {
    if (e.target.classList.contains('modal')) {
        e.target.style.display = 'none';
        document.body.classList.remove('modal-open');
    }
});

// Add keyboard escape listener
document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
        closeModal();
        closeEditModal();
    }
});