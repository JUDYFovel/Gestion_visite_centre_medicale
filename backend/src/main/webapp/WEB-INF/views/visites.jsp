<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="layout/header.jsp" %>

<h2 class="page-title mb-4">
    <i class="bi bi-calendar-check me-2"></i>
    Visites
</h2>

<div id="alertContainer"></div>

<div class="card border-0 shadow-card">
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead class="table-light">
                    <tr>
                        <th>Médecin</th>
                        <th>Patient</th>
                        <th>Date</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody id="visitesTableBody">
                    <%
                        java.util.List<com.centremedical.dto.VisiteDTO> visites = (java.util.List<com.centremedical.dto.VisiteDTO>) request.getAttribute("visites");
                        if (visites != null) {
                            for (com.centremedical.dto.VisiteDTO v : visites) {
                    %>
                    <tr data-codemed="<%= v.getCodemed() %>" data-codepat="<%= v.getCodepat() %>" data-date="<%= v.getDate() %>">
                        <td><%= v.getNomMedecin() + " " + v.getPrenomMedecin() %></td>
                        <td><%= v.getNomPatient() + " " + v.getPrenomPatient() %></td>
                        <td><%= v.getDate() %></td>
                        <td class="text-end">
                            <button class="btn btn-outline-primary btn-sm me-1" title="Voir" onclick="viewVisite('<%= v.getCodemed() %>', '<%= v.getCodepat() %>', '<%= v.getDate() %>')"><i class="bi bi-eye"></i></button>
                            <button class="btn btn-outline-warning btn-sm me-1" title="Modifier" onclick="editVisite('<%= v.getCodemed() %>', '<%= v.getCodepat() %>', '<%= v.getDate() %>')"><i class="bi bi-pencil"></i></button>
                            <button class="btn btn-outline-danger btn-sm" title="Supprimer" onclick="deleteVisite('<%= v.getCodemed() %>', '<%= v.getCodepat() %>', '<%= v.getDate() %>')"><i class="bi bi-trash"></i></button>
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
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#visiteModal" onclick="openCreateVisite()">
        <i class="bi bi-plus-lg me-1"></i> Ajouter
    </button>
</div>

<div class="modal fade" id="visiteModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="visiteModalTitle"><i class="bi bi-plus-lg me-2"></i>Ajouter une visite</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form id="visiteForm">
                <div class="modal-body">
                    <input type="hidden" id="oldCodemed">
                    <input type="hidden" id="oldCodepat">
                    <input type="hidden" id="oldDate">
                    <div class="mb-3">
                        <label class="form-label">Médecin</label>
                        <select class="form-select" id="codemed" required>
                            <option value="">Sélectionner</option>
                            <%
                                java.util.List<com.centremedical.dto.MedecinDTO> medecins = (java.util.List<com.centremedical.dto.MedecinDTO>) request.getAttribute("medecins");
                                if (medecins != null) {
                                    for (com.centremedical.dto.MedecinDTO m : medecins) {
                            %>
                            <option value="<%= m.getCode() %>"><%= m.getNom() + " " + m.getPrenom() + " (" + m.getGrade() + ")" %></option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Patient</label>
                        <select class="form-select" id="codepat" required>
                            <option value="">Sélectionner</option>
                            <%
                                java.util.List<com.centremedical.dto.PatientDTO> patients = (java.util.List<com.centremedical.dto.PatientDTO>) request.getAttribute("patients");
                                if (patients != null) {
                                    for (com.centremedical.dto.PatientDTO p : patients) {
                            %>
                            <option value="<%= p.getCode() %>"><%= p.getNom() + " " + p.getPrenom() %></option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Date</label>
                        <input type="date" class="form-control" id="date" required>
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
                <p>Êtes-vous sûr de vouloir supprimer cette visite ?</p>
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
    let visiteModal = null;
    let deleteModal = null;
    let deleteData = null;

    document.addEventListener('DOMContentLoaded', function() {
        visiteModal = new bootstrap.Modal(document.getElementById('visiteModal'));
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

    function openCreateVisite() {
        document.getElementById('visiteForm').reset();
        document.getElementById('oldCodemed').value = '';
        document.getElementById('oldCodepat').value = '';
        document.getElementById('oldDate').value = '';
        document.getElementById('visiteModalTitle').innerHTML = '<i class="bi bi-plus-lg me-2"></i>Ajouter une visite';
    }

    function viewVisite(codemed, codepat, date) {
        fetch(contextPath + '/api/visites/' + codemed + '/' + codepat + '/' + date)
            .then(r => r.json())
            .then(v => {
                document.getElementById('oldCodemed').value = v.codemed;
                document.getElementById('oldCodepat').value = v.codepat;
                document.getElementById('oldDate').value = v.date;
                document.getElementById('codemed').value = v.codemed;
                document.getElementById('codepat').value = v.codepat;
                document.getElementById('date').value = v.date;
                document.getElementById('visiteModalTitle').innerHTML = '<i class="bi bi-eye me-2"></i>Voir visite';
                visiteModal.show();
            });
    }

    function editVisite(codemed, codepat, date) {
        viewVisite(codemed, codepat, date);
        document.getElementById('visiteModalTitle').innerHTML = '<i class="bi bi-pencil me-2"></i>Modifier la visite';
    }

    function setupForm() {
        document.getElementById('visiteForm').addEventListener('submit', function(e) {
            e.preventDefault();
            const oldCodemed = document.getElementById('oldCodemed').value;
            const oldCodepat = document.getElementById('oldCodepat').value;
            const oldDate = document.getElementById('oldDate').value;
            const data = {
                codemed: document.getElementById('codemed').value,
                codepat: document.getElementById('codepat').value,
                date: document.getElementById('date').value
            };
            const isEdit = oldCodemed && oldCodepat && oldDate;
            const method = isEdit ? 'PUT' : 'POST';
            const url = isEdit ? contextPath + '/api/visites/' + oldCodemed + '/' + oldCodepat + '/' + oldDate : contextPath + '/api/visites';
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
                showAlert(isEdit ? 'Visite modifiée avec succès' : 'Visite ajoutée avec succès', 'success', function() {
                    visiteModal.hide();
                    location.reload();
                });
            })
            .catch(err => showAlert(err.message, 'danger'));
        });
    }

    function deleteVisite(codemed, codepat, date) {
        deleteData = { codemed: codemed, codepat: codepat, date: date };
        deleteModal.show();
    }

    function setupDelete() {
        document.getElementById('confirmDeleteBtn').addEventListener('click', function() {
            fetch(contextPath + '/api/visites/' + deleteData.codemed + '/' + deleteData.codepat + '/' + deleteData.date, { method: 'DELETE' })
                .then(r => {
                    if (!r.ok) throw new Error('Erreur lors de la suppression');
                    showAlert('Visite supprimée avec succès', 'success', function() {
                        deleteModal.hide();
                        location.reload();
                    });
                })
                .catch(() => showAlert('Une erreur est survenue lors de la suppression', 'danger'));
        });
    }
</script>

<%@ include file="layout/footer.jsp" %>
