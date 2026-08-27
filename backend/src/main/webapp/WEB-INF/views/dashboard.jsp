<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="layout/header.jsp" %>

<h2 class="page-title mb-4">
    <i class="bi bi-speedometer2 me-2"></i>
    Tableau de bord
</h2>
<p class="text-muted mt-1 mb-0">Vue d'ensemble du centre médical</p>

<div class="row g-4 mb-4">
    <div class="col-md-4">
        <div class="card border-0 shadow-card h-100 dashboard-card" style="border-left: 4px solid #0ea5e9; animation-delay: 0.05s;">
            <div class="card-body p-4">
                <div class="d-flex justify-content-between align-items-start">
                    <div style="flex: 1;">
                        <p class="text-muted mb-2 fw-medium" style="font-size: 0.875rem; text-transform: uppercase; letter-spacing: 0.05em;">Médecins</p>
                        <p class="display-6 fw-bold mb-2" style="color: #0ea5e9; line-height: 1;">${medecinsCount}</p>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge px-2 py-1" style="background: linear-gradient(135deg, rgba(14, 165, 233, 0.15) 0%, rgba(14, 165, 233, 0.05) 100%); color: #0ea5e9; font-size: 0.75rem; border: 1px solid rgba(14, 165, 233, 0.2);">
                                <i class="bi bi-arrow-up-short me-1"></i>+12%
                            </span>
                            <span class="text-muted" style="font-size: 0.75rem;">vs mois dernier</span>
                        </div>
                    </div>
                    <div class="stat-icon rounded-circle d-flex align-items-center justify-content-center" style="width: 64px; height: 64px; background: linear-gradient(135deg, rgba(14, 165, 233, 0.15) 0%, rgba(14, 165, 233, 0.05) 100%); color: #0ea5e9; animation-delay: 0.5s;">
                        <i class="bi bi-person-badge fs-2"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card border-0 shadow-card h-100 dashboard-card" style="border-left: 4px solid #10b981; animation-delay: 0.1s;">
            <div class="card-body p-4">
                <div class="d-flex justify-content-between align-items-start">
                    <div style="flex: 1;">
                        <p class="text-muted mb-2 fw-medium" style="font-size: 0.875rem; text-transform: uppercase; letter-spacing: 0.05em;">Patients</p>
                        <p class="display-6 fw-bold mb-2" style="color: #10b981; line-height: 1;">${patientsCount}</p>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge px-2 py-1" style="background: linear-gradient(135deg, rgba(16, 185, 129, 0.15) 0%, rgba(16, 185, 129, 0.05) 100%); color: #10b981; font-size: 0.75rem; border: 1px solid rgba(16, 185, 129, 0.2);">
                                <i class="bi bi-arrow-up-short me-1"></i>+8%
                            </span>
                            <span class="text-muted" style="font-size: 0.75rem;">vs mois dernier</span>
                        </div>
                    </div>
                    <div class="stat-icon rounded-circle d-flex align-items-center justify-content-center" style="width: 64px; height: 64px; background: linear-gradient(135deg, rgba(16, 185, 129, 0.15) 0%, rgba(16, 185, 129, 0.05) 100%); color: #10b981; animation-delay: 0.5s;">
                        <i class="bi bi-people fs-2"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card border-0 shadow-card h-100 dashboard-card" style="border-left: 4px solid #f59e0b; animation-delay: 0.15s;">
            <div class="card-body p-4">
                <div class="d-flex justify-content-between align-items-start">
                    <div style="flex: 1;">
                        <p class="text-muted mb-2 fw-medium" style="font-size: 0.875rem; text-transform: uppercase; letter-spacing: 0.05em;">Visites</p>
                        <p class="display-6 fw-bold mb-2" style="color: #f59e0b; line-height: 1;">${visitesCount}</p>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge px-2 py-1" style="background: linear-gradient(135deg, rgba(245, 158, 11, 0.15) 0%, rgba(245, 158, 11, 0.05) 100%); color: #f59e0b; font-size: 0.75rem; border: 1px solid rgba(245, 158, 11, 0.2);">
                                <i class="bi bi-arrow-up-short me-1"></i>+24%
                            </span>
                            <span class="text-muted" style="font-size: 0.75rem;">vs mois dernier</span>
                        </div>
                    </div>
                    <div class="stat-icon rounded-circle d-flex align-items-center justify-content-center" style="width: 64px; height: 64px; background: linear-gradient(135deg, rgba(245, 158, 11, 0.15) 0%, rgba(245, 158, 11, 0.05) 100%); color: #f59e0b; animation-delay: 1s;">
                        <i class="bi bi-calendar-check fs-2"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="row g-4 mb-4">
    <div class="col-md-8">
        <div class="card border-0 shadow-card chart-container" style="animation-delay: 0.2s;">
            <div class="card-body p-4">
                <div style="height: 360px;">
                    <canvas id="visitesParMedecinChart"></canvas>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card border-0 shadow-card chart-container" style="animation-delay: 0.3s;">
            <div class="card-body p-4">
                <div style="height: 360px;">
                    <canvas id="patientsParSexeChart"></canvas>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="row g-4 mb-4">
    <div class="col-md-6">
        <div class="card border-0 shadow-card chart-container" style="animation-delay: 0.4s;">
            <div class="card-body p-4">
                <div style="height: 320px;">
                    <canvas id="repartitionGlobaleChart"></canvas>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-6">
        <div class="card border-0 shadow-card chart-container" style="animation-delay: 0.5s;">
            <div class="card-body p-4">
                <div style="height: 320px;">
                    <canvas id="evolutionVisitesChart"></canvas>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="card border-0 shadow-card welcome-card" style="animation-delay: 0.6s;">
    <div class="card-body p-4">
        <div class="d-flex align-items-center gap-3">
            <div class="rounded-circle d-flex align-items-center justify-content-center flex-shrink-0" style="width: 48px; height: 48px; background: linear-gradient(135deg, rgba(14, 165, 233, 0.15) 0%, rgba(139, 92, 246, 0.15) 100%); color: #0ea5e9; box-shadow: 0 4px 12px rgba(14, 165, 233, 0.2);">
                <i class="bi bi-info-circle fs-3"></i>
            </div>
            <div>
                <h5 class="mb-1 fw-semibold chart-title" style="color: #0f172a;">Bienvenue dans l'application de gestion du centre médical</h5>
                <p class="text-muted mb-0">Utilisez le menu de navigation pour accéder aux différentes sections : gestion des patients, des médecins et des visites.</p>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
<script>
    window.addEventListener('load', function() {
        const visitesParMedecin = {};
        <%
            java.util.Map<String, Integer> visitesParMedecinMap = new java.util.LinkedHashMap<>();
            for (com.centremedical.dto.VisiteDTO v : (java.util.List<com.centremedical.dto.VisiteDTO>) request.getAttribute("visites")) {
                visitesParMedecinMap.put(v.getCodemed(), visitesParMedecinMap.getOrDefault(v.getCodemed(), 0) + 1);
            }
            for (java.util.Map.Entry<String, Integer> entry : visitesParMedecinMap.entrySet()) {
        %>
        visitesParMedecin['<%= entry.getKey() %>'] = <%= entry.getValue() %>;
        <%
            }
        %>
        const ctx1 = document.getElementById('visitesParMedecinChart');
        if (ctx1) {
            new Chart(ctx1.getContext('2d'), {
                type: 'bar',
                data: {
                    labels: Object.keys(visitesParMedecin),
                    datasets: [{
                        label: 'Nombre de visites',
                        data: Object.values(visitesParMedecin),
                        backgroundColor: [
                            'rgba(14, 165, 233, 0.85)',
                            'rgba(16, 185, 129, 0.85)',
                            'rgba(245, 158, 11, 0.85)',
                            'rgba(139, 92, 246, 0.85)',
                            'rgba(236, 72, 153, 0.85)'
                        ],
                        borderColor: [
                            'rgba(14, 165, 233, 1)',
                            'rgba(16, 185, 129, 1)',
                            'rgba(245, 158, 11, 1)',
                            'rgba(139, 92, 246, 1)',
                            'rgba(236, 72, 153, 1)'
                        ],
                        borderWidth: 3,
                        borderRadius: 12,
                        borderSkipped: false,
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    animation: {
                        duration: 1500,
                        easing: 'easeInOutQuart'
                    },
                    plugins: {
                        legend: { display: false },
                        title: { display: true, text: '📊 Visites par médecin', font: { size: 18, weight: '700' }, color: '#0f172a', padding: { bottom: 24 } },
                        tooltip: {
                            backgroundColor: 'rgba(15, 23, 42, 0.95)',
                            padding: 16,
                            cornerRadius: 12,
                            titleFont: { size: 15, weight: '700' },
                            bodyFont: { size: 14 },
                            displayColors: true,
                            boxPadding: 4
                        }
                    },
                    scales: {
                        y: { beginAtZero: true, ticks: { stepSize: 1, color: '#64748b', font: { weight: '500' } }, grid: { color: 'rgba(148, 163, 184, 0.15)' } },
                        x: { ticks: { color: '#64748b', font: { weight: '500' } }, grid: { display: false } }
                    }
                }
            });
        }

        const patientsParSexe = { M: 0, F: 0 };
        <%
            java.util.Map<String, Integer> patientsParSexeMap = new java.util.LinkedHashMap<>();
            for (com.centremedical.dto.PatientDTO p : (java.util.List<com.centremedical.dto.PatientDTO>) request.getAttribute("patients")) {
                String sexe = p.getSexe();
                patientsParSexeMap.put(sexe, patientsParSexeMap.getOrDefault(sexe, 0) + 1);
            }
            for (java.util.Map.Entry<String, Integer> entry : patientsParSexeMap.entrySet()) {
        %>
        patientsParSexe['<%= entry.getKey() %>'] = <%= entry.getValue() %>;
        <%
            }
        %>
        const ctx2 = document.getElementById('patientsParSexeChart');
        if (ctx2) {
            new Chart(ctx2.getContext('2d'), {
                type: 'pie',
                data: {
                    labels: Object.keys(patientsParSexe),
                    datasets: [{
                        data: Object.values(patientsParSexe),
                        backgroundColor: [
                            'rgba(14, 165, 233, 0.9)',
                            'rgba(244, 63, 94, 0.9)',
                            'rgba(148, 163, 184, 0.9)'
                        ],
                        borderColor: [
                            'rgba(14, 165, 233, 1)',
                            'rgba(244, 63, 94, 1)',
                            'rgba(148, 163, 184, 1)'
                        ],
                        borderWidth: 4,
                        hoverOffset: 12,
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    animation: {
                        duration: 1800,
                        easing: 'easeInOutQuart'
                    },
                    plugins: {
                        legend: { position: 'bottom', labels: { padding: 24, usePointStyle: true, pointStyle: 'circle', font: { size: 14, weight: '600' } } },
                        title: { display: true, text: '👥 Répartition des patients par sexe', font: { size: 18, weight: '700' }, color: '#0f172a', padding: { bottom: 24 } },
                        tooltip: {
                            backgroundColor: 'rgba(15, 23, 42, 0.95)',
                            padding: 16,
                            cornerRadius: 12,
                            titleFont: { size: 15, weight: '700' },
                            bodyFont: { size: 14 },
                            boxPadding: 4
                        }
                    }
                }
            });
        }

        const ctx3 = document.getElementById('repartitionGlobaleChart');
        if (ctx3) {
            new Chart(ctx3.getContext('2d'), {
                type: 'doughnut',
                data: {
                    labels: ['Médecins', 'Patients', 'Visites'],
                    datasets: [{
                        data: [${medecinsCount}, ${patientsCount}, ${visitesCount}],
                        backgroundColor: [
                            'rgba(14, 165, 233, 0.9)',
                            'rgba(16, 185, 129, 0.9)',
                            'rgba(245, 158, 11, 0.9)'
                        ],
                        borderColor: [
                            'rgba(14, 165, 233, 1)',
                            'rgba(16, 185, 129, 1)',
                            'rgba(245, 158, 11, 1)'
                        ],
                        borderWidth: 4,
                        hoverOffset: 12,
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    animation: {
                        duration: 1800,
                        easing: 'easeInOutQuart'
                    },
                    cutout: '60%',
                    plugins: {
                        legend: { position: 'bottom', labels: { padding: 24, usePointStyle: true, pointStyle: 'circle', font: { size: 14, weight: '600' } } },
                        title: { display: true, text: '📊 Répartition globale', font: { size: 18, weight: '700' }, color: '#0f172a', padding: { bottom: 24 } },
                        tooltip: {
                            backgroundColor: 'rgba(15, 23, 42, 0.95)',
                            padding: 16,
                            cornerRadius: 12,
                            titleFont: { size: 15, weight: '700' },
                            bodyFont: { size: 14 },
                            boxPadding: 4
                        }
                    }
                }
            });
        }

        const visitesParJour = {};
        <%
            java.util.Map<String, Integer> visitesParJourMap = new java.util.LinkedHashMap<>();
            for (com.centremedical.dto.VisiteDTO v : (java.util.List<com.centremedical.dto.VisiteDTO>) request.getAttribute("visites")) {
                String dateKey = v.getDate() != null ? v.getDate().toString() : "Inconnue";
                visitesParJourMap.put(dateKey, visitesParJourMap.getOrDefault(dateKey, 0) + 1);
            }
            java.util.List<String> lastLabels = new java.util.ArrayList<>(visitesParJourMap.keySet());
            java.util.List<Integer> lastData = new java.util.ArrayList<>();
            for (int i = Math.max(0, lastLabels.size() - 7); i < lastLabels.size(); i++) {
                lastData.add(visitesParJourMap.get(lastLabels.get(i)));
            }
            for (int i = 0; i < lastLabels.size(); i++) {
                if (i >= lastLabels.size() - 7) {
        %>
        visitesParJour['<%= lastLabels.get(i) %>'] = <%= visitesParJourMap.get(lastLabels.get(i)) %>;
        <%
                }
            }
        %>
        const lineLabels = Object.keys(visitesParJour);
        const lineData = lineLabels.map(l => visitesParJour[l]);
        const ctx4 = document.getElementById('evolutionVisitesChart');
        if (ctx4) {
            new Chart(ctx4.getContext('2d'), {
                type: 'line',
                data: {
                    labels: lineLabels,
                    datasets: [{
                        label: 'Visites',
                        data: lineData,
                        borderColor: 'rgba(14, 165, 233, 1)',
                        backgroundColor: function(context) {
                            const chart = context.chart;
                            const {ctx, chartArea} = chart;
                            if (!chartArea) return 'rgba(14, 165, 233, 0.1)';
                            const gradient = ctx.createLinearGradient(0, chartArea.top, 0, chartArea.bottom);
                            gradient.addColorStop(0, 'rgba(14, 165, 233, 0.3)');
                            gradient.addColorStop(1, 'rgba(14, 165, 233, 0.02)');
                            return gradient;
                        },
                        fill: true,
                        tension: 0.4,
                        pointBackgroundColor: 'rgba(14, 165, 233, 1)',
                        pointBorderColor: '#fff',
                        pointBorderWidth: 3,
                        pointRadius: 6,
                        pointHoverRadius: 9,
                        pointHoverBorderWidth: 3,
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    animation: {
                        duration: 2000,
                        easing: 'easeInOutQuart'
                    },
                    plugins: {
                        legend: { display: false },
                        title: { display: true, text: '📈 Évolution des visites (7 derniers jours)', font: { size: 18, weight: '700' }, color: '#0f172a', padding: { bottom: 24 } },
                        tooltip: {
                            backgroundColor: 'rgba(15, 23, 42, 0.95)',
                            padding: 16,
                            cornerRadius: 12,
                            titleFont: { size: 15, weight: '700' },
                            bodyFont: { size: 14 },
                            boxPadding: 4
                        }
                    },
                    scales: {
                        y: { beginAtZero: true, ticks: { stepSize: 1, color: '#64748b', font: { weight: '500' } }, grid: { color: 'rgba(148, 163, 184, 0.15)' } },
                        x: { ticks: { color: '#64748b', font: { weight: '500' } }, grid: { display: false } }
                    }
                }
            });
        }
    });
</script>

<%@ include file="layout/footer.jsp" %>
