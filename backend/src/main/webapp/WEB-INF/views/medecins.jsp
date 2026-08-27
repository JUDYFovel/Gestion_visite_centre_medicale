<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="layout/header.jsp" %>

<h2 class="page-title mb-4">
    <i class="bi bi-person-badge me-2"></i>
    Médecins
</h2>

<div id="alertContainer"></div>

<div class="card border-0 shadow-card">
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead class="table-light">
                    <tr>
                        <th>Code</th>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Grade</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody id="medecinsTableBody">
                    <%
                        java.util.List<com.centremedical.dto.MedecinDTO> medecins = (java.util.List<com.centremedical.dto.MedecinDTO>) request.getAttribute("medecins");
                        if (medecins != null) {
                            for (com.centremedical.dto.MedecinDTO m : medecins) {
                    %>
                    <tr data-code="<%= m.getCode() %>">
                        <td><%= m.getCode() %></td>
                        <td><%= m.getNom() %></td>
                        <td><%= m.getPrenom() %></td>
                        <td><%= m.getGrade() %></td>
                        <td class="text-end">
                            <button class="btn btn-outline-primary btn-sm me-1" title="Voir" onclick="viewMedecin('<%= m.getCode() %>')"><i class="bi bi-eye"></i></button>
                            <button class="btn btn-outline-warning btn-sm me-1" title="Modifier" onclick="editMedecin('<%= m.getCode() %>')"><i class="bi bi-pencil"></i></button>
                            <button class="btn btn-outline-danger btn-sm" title="Supprimer" onclick="deleteMedecin('<%= m.getCode() %>')"><i class="bi bi-trash"></i></button>
                        </td>
                    </tr>
                    <%
                            }
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<div class="d-flex justify-content-end mb-4">
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#medecinModal" onclick="openCreateMedecin()">
        <i class="bi bi-plus-lg me-1"></i> Ajouter
    </button>
</div>

<div class="modal fade" id="medecinModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="medecinModalTitle"><i class="bi bi-plus-lg me-2"></i>Ajouter un médecin</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form id="medecinForm">
                <div class="modal-body">
                    <input type="hidden" id="medecinCode">
                    <div class="mb-3">
                        <label class="form-label">Code médecin</label>
                        <input type="text" class="form-control" id="code" required maxlength="20">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Nom</label>
                        <input type="text" class="form-control" id="nom" required maxlength="100">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Prénom</label>
                        <input type="text" class="form-control" id="prenom" required maxlength="100">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Grade</label>
                        <input type="text" class="form-control" id="grade" required maxlength="50">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Annuler</button>
                    <button type="submit" class="btn btn-primary">Enregistrer</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="deleteModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Confirmation</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p>Êtes-vous sûr de vouloir supprimer le médecin <strong id="deleteMedecinInfo"></strong> ?</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Annuler</button>
                <button type="button" class="btn btn-danger" id="confirmDeleteBtn">Supprimer</button>
            </div>
        </div>
    </div>
</div>

<script>
    const contextPath = '<%= request.getContextPath() %>';
    let medecinModal = null;
    let deleteModal = null;
    let deleteCode = null;

    document.addEventListener('DOMContentLoaded', function() {
        medecinModal = new bootstrap.Modal(document.getElementById('medecinModal'));
        deleteModal = new bootstrap.Modal(document.getElementById('deleteModal'));
        setupForm();
        setupDelete();
    });

    function showAlert(message, type, onClose) {
        const container = document.getElementById('alertContainer');
        const alert = document.createElement('div');
        alert.className = 'alert alert-' + type + ' alert-dismissible fade show d-flex align-items-center';
        alert.style.animation = 'fadeInUp 0.5s cubic-bezier(0.16, 1, 0.3, 1)';
        alert.innerHTML = '<i class="bi ' + (type === 'success' ? 'bi-check-circle-fill' : 'bi-exclamation-triangle-fill') + ' me-2"></i><div class="flex-grow-1">' + message + '</div><button type="button" class="btn-close" data-bs-dismiss="alert"></button>';
        container.appendChild(alert);
        const timer = setTimeout(() => {
            alert.remove();
            if (typeof onClose === 'function') onClose();
        }, 3000);
        alert.addEventListener('closed.bs.alert', () => {
            clearTimeout(timer);
            if (typeof onClose === 'function') onClose();
        });
    }

    function openCreateMedecin() {
        document.getElementById('medecinForm').reset();
        document.getElementById('medecinCode').value = '';
        document.getElementById('code').disabled = false;
        document.getElementById('medecinModalTitle').innerHTML = '<i class="bi bi-plus-lg me-2"></i>Ajouter un médecin';
    }

    function viewMedecin(code) {
        fetch(contextPath + '/api/medecins/' + code)
            .then(r => r.json())
            .then(m => {
                document.getElementById('medecinCode').value = m.code;
                document.getElementById('code').value = m.code;
                document.getElementById('code').disabled = true;
                document.getElementById('nom').value = m.nom;
                document.getElementById('prenom').value = m.prenom;
                document.getElementById('grade').value = m.grade;
                document.getElementById('medecinModalTitle').innerHTML = '<i class="bi bi-eye me-2"></i>Voir médecin';
                medecinModal.show();
            });
    }

    function editMedecin(code) {
        viewMedecin(code);
        document.getElementById('medecinModalTitle').innerHTML = '<i class="bi bi-pencil me-2"></i>Modifier le médecin';
    }

    function setupForm() {
        document.getElementById('medecinForm').addEventListener('submit', function(e) {
            e.preventDefault();
            const code = document.getElementById('medecinCode').value;
            const data = {
                code: document.getElementById('code').value,
                nom: document.getElementById('nom').value,
                prenom: document.getElementById('prenom').value,
                grade: document.getElementById('grade').value
            };
            const method = code ? 'PUT' : 'POST';
            const url = code ? contextPath + '/api/medecins/' + code : contextPath + '/api/medecins';
            fetch(url, {
                method: method,
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(data)
            })
            .then(r => {
                if (!r.ok) return r.json().then(err => { throw new Error(err.message || 'Erreur'); });
                return r.json();
            })
            .then(() => {
                showAlert(code ? 'Médecin modifié avec succès' : 'Médecin ajouté avec succès', 'success', function() {
                    medecinModal.hide();
                    location.reload();
                });
            })
            .catch(err => showAlert(err.message, 'danger'));
        });
    }

    function deleteMedecin(code) {
        deleteCode = code;
        document.getElementById('deleteMedecinInfo').textContent = code;
        deleteModal.show();
    }

    function setupDelete() {
        document.getElementById('confirmDeleteBtn').addEventListener('click', function() {
            fetch(contextPath + '/api/medecins/' + deleteCode, { method: 'DELETE' })
                .then(r => {
                    if (!r.ok) throw new Error('Erreur lors de la suppression');
                    showAlert('Médecin supprimé avec succès', 'success', function() {
                        deleteModal.hide();
                        location.reload();
                    });
                })
                .catch(() => showAlert('Une erreur est survenue lors de la suppression', 'danger'));
        });
    }
</script>

<%@ include file="layout/footer.jsp" %>
