<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="layout/header.jsp" %>

<h2 class="page-title mb-4">
    <i class="bi bi-people me-2"></i>
    Patients
</h2>

<div id="alertContainer"></div>

<div class="card mb-4 border-0 shadow-card">
    <div class="card-body">
        <h5 class="mb-3"><i class="bi bi-search me-2"></i>Recherche</h5>
        <div class="input-group">
            <input type="text" class="form-control form-control-sm" id="searchInput" placeholder="Rechercher par code, nom, prénom, sexe ou adresse..." autocomplete="off">
            <span class="input-group-text" id="searchSpinner" style="display: none;">
                <div class="spinner-border spinner-border-sm" role="status"><span class="visually-hidden">Recherche...</span></div>
            </span>
        </div>
    </div>
</div>

<div class="card border-0 shadow-card">
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead class="table-light">
                    <tr>
                        <th>Code</th>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Sexe</th>
                        <th>Adresse</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody id="patientsTableBody">
                    <%
                        java.util.List<com.centremedical.dto.PatientDTO> patients = (java.util.List<com.centremedical.dto.PatientDTO>) request.getAttribute("patients");
                        if (patients != null) {
                            for (com.centremedical.dto.PatientDTO p : patients) {
                    %>
                    <tr data-code="<%= p.getCode() %>">
                        <td><%= p.getCode() %></td>
                        <td><%= p.getNom() %></td>
                        <td><%= p.getPrenom() %></td>
                        <td><%= "M".equals(p.getSexe()) ? "Masculin" : "F".equals(p.getSexe()) ? "Féminin" : p.getSexe() %></td>
                        <td><%= p.getAdresse() %></td>
                        <td class="text-end">
                            <button class="btn btn-outline-primary btn-sm me-1" title="Voir" onclick="viewPatient('<%= p.getCode() %>')"><i class="bi bi-eye"></i></button>
                            <button class="btn btn-outline-warning btn-sm me-1" title="Modifier" onclick="editPatient('<%= p.getCode() %>')"><i class="bi bi-pencil"></i></button>
                            <button class="btn btn-outline-danger btn-sm" title="Supprimer" onclick="deletePatient('<%= p.getCode() %>')"><i class="bi bi-trash"></i></button>
                        </td>
                    </tr>
                    <%
                            }
                        }
                    %>
                </tbody>
            </table>
            <div id="noResult" class="text-center py-4 text-muted" style="display: none;">Aucun patient trouvé</div>
        </div>
    </div>
</div>

<div class="d-flex justify-content-end mb-4">
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#patientModal" onclick="openCreatePatient()">
        <i class="bi bi-plus-lg me-1"></i> Ajouter
    </button>
</div>

<div class="modal fade" id="patientModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="patientModalTitle"><i class="bi bi-plus-lg me-2"></i>Ajouter un patient</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form id="patientForm">
                <div class="modal-body">
                    <input type="hidden" id="patientCode">
                    <div class="mb-3">
                        <label class="form-label">Code patient</label>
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
                        <label class="form-label">Sexe</label>
                        <select class="form-select" id="sexe" required>
                            <option value="">Sélectionner</option>
                            <option value="M">Masculin</option>
                            <option value="F">Féminin</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Adresse</label>
                        <input type="text" class="form-control" id="adresse" required maxlength="255">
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
                <p>Êtes-vous sûr de vouloir supprimer le patient <strong id="deletePatientInfo"></strong> ?</p>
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
    let patientModal = null;
    let deleteModal = null;
    let deleteCode = null;
    let isSubmitting = false;

    document.addEventListener('DOMContentLoaded', function() {
        patientModal = new bootstrap.Modal(document.getElementById('patientModal'));
        deleteModal = new bootstrap.Modal(document.getElementById('deleteModal'));
        setupSearch();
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

    function setupSearch() {
        const input = document.getElementById('searchInput');
        const spinner = document.getElementById('searchSpinner');
        let timer;
        input.addEventListener('input', function() {
            clearTimeout(timer);
            const query = this.value.trim();
            if (!query) {
                loadAllPatients();
                return;
            }
            spinner.style.display = 'block';
            timer = setTimeout(() => {
                fetch(contextPath + '/api/patients/search', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ q: query })
                })
                .then(r => r.json())
                .then(data => {
                    renderPatients(data);
                    spinner.style.display = 'none';
                })
                .catch(() => {
                    showAlert('Erreur lors de la recherche', 'danger');
                    spinner.style.display = 'none';
                });
            }, 300);
        });
    }

    function loadAllPatients() {
        document.getElementById('searchInput').value = '';
        fetch(contextPath + '/api/patients')
            .then(r => {
                if (!r.ok) throw new Error('Erreur lors du chargement');
                return r.json();
            })
            .then(data => renderPatients(data))
            .catch(err => showAlert(err.message, 'danger'));
    }

    function renderPatients(data) {
        const tbody = document.getElementById('patientsTableBody');
        const noResult = document.getElementById('noResult');
        tbody.innerHTML = '';
        if (!data || data.length === 0) {
            noResult.style.display = 'block';
        } else {
            noResult.style.display = 'none';
            data.forEach(p => {
                const tr = document.createElement('tr');
                tr.dataset.code = p.code || '';
                const code = p.code || '';
                const nom = p.nom || '';
                const prenom = p.prenom || '';
                const sexe = p.sexe || '';
                const adresse = p.adresse || '';
                tr.innerHTML = '<td>' + code + '</td>' +
                    '<td>' + nom + '</td>' +
                    '<td>' + prenom + '</td>' +
                    '<td>' + sexe + '</td>' +
                    '<td>' + adresse + '</td>' +
                    '<td class="text-end">' +
                    '<button class="btn btn-outline-primary btn-sm me-1" title="Voir" onclick="viewPatient(\'' + code + '\')"><i class="bi bi-eye"></i></button>' +
                    '<button class="btn btn-outline-warning btn-sm me-1" title="Modifier" onclick="editPatient(\'' + code + '\')"><i class="bi bi-pencil"></i></button>' +
                    '<button class="btn btn-outline-danger btn-sm" title="Supprimer" onclick="deletePatient(\'' + code + '\')"><i class="bi bi-trash"></i></button>' +
                    '</td>';
                tbody.appendChild(tr);
            });
        }
    }

    function openCreatePatient() {
        document.getElementById('patientForm').reset();
        document.getElementById('patientCode').value = '';
        document.getElementById('code').disabled = false;
        document.getElementById('patientModalTitle').innerHTML = '<i class="bi bi-plus-lg me-2"></i>Ajouter un patient';
    }

    function viewPatient(code) {
        fetch(contextPath + '/api/patients/' + code)
            .then(r => r.json())
            .then(p => {
                document.getElementById('patientCode').value = p.code;
                document.getElementById('code').value = p.code;
                document.getElementById('code').disabled = true;
                document.getElementById('nom').value = p.nom;
                document.getElementById('prenom').value = p.prenom;
                document.getElementById('sexe').value = p.sexe;
                document.getElementById('adresse').value = p.adresse;
                document.getElementById('patientModalTitle').innerHTML = '<i class="bi bi-eye me-2"></i>Voir patient';
                patientModal.show();
            });
    }

    function editPatient(code) {
        viewPatient(code);
        document.getElementById('patientModalTitle').innerHTML = '<i class="bi bi-pencil me-2"></i>Modifier le patient';
    }

    function setupForm() {
        document.getElementById('patientForm').addEventListener('submit', function(e) {
            e.preventDefault();
            if (isSubmitting) return;
            isSubmitting = true;
            const code = document.getElementById('patientCode').value;
            const data = {
                code: document.getElementById('code').value,
                nom: document.getElementById('nom').value,
                prenom: document.getElementById('prenom').value,
                sexe: document.getElementById('sexe').value,
                adresse: document.getElementById('adresse').value
            };
            const method = code ? 'PUT' : 'POST';
            const url = code ? contextPath + '/api/patients/' + code : contextPath + '/api/patients';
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
                showAlert(code ? 'Patient modifié avec succès' : 'Patient ajouté avec succès', 'success', function() {
                    patientModal.hide();
                    setTimeout(function() {
                        loadAllPatients();
                        isSubmitting = false;
                    }, 200);
                });
            })
            .catch(err => {
                showAlert(err.message, 'danger');
                isSubmitting = false;
            });
        });
    }

    function deletePatient(code) {
        deleteCode = code;
        document.getElementById('deletePatientInfo').textContent = code;
        deleteModal.show();
    }

    function setupDelete() {
        document.getElementById('confirmDeleteBtn').addEventListener('click', function() {
            if (isSubmitting) return;
            isSubmitting = true;
            fetch(contextPath + '/api/patients/' + deleteCode, { method: 'DELETE' })
                .then(r => {
                    if (!r.ok) throw new Error('Erreur lors de la suppression');
                    showAlert('Patient supprimé avec succès', 'success', function() {
                        deleteModal.hide();
                        setTimeout(function() {
                            loadAllPatients();
                            isSubmitting = false;
                        }, 200);
                    });
                })
                .catch(() => {
                    showAlert('Une erreur est survenue lors de la suppression', 'danger');
                    isSubmitting = false;
                });
        });
    }
</script>

<%@ include file="layout/footer.jsp" %>
