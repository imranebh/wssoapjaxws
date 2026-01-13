<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="proxy.BanqueService" %>
<%@ page import="proxy.BanqueWS" %>
<%@ page import="proxy.Compte" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Banque Web Service Client</title>
</head>
<body>
    <div class="container">
        <h1> Banque Web Service Client</h1>
        
        <!-- Currency Conversion Section -->
        <div class="section">
            <h2>💱 Conversion Euro vers DH</h2>
            <form method="post" action="">
                <div class="form-group">
                    <label for="montantEuro">Montant en Euro :</label>
                    <input type="number" id="montantEuro" name="montantEuro" placeholder="Entrez le montant" step="0.01">
                </div>
                <button type="submit" name="action" value="convert">Convertir</button>
                
                <%
                    String action = request.getParameter("action");
                    String montantStr = request.getParameter("montantEuro");
                    
                    if ("convert".equals(action) && montantStr != null && !montantStr.isEmpty()) {
                        try {
                            double montant = Double.parseDouble(montantStr);
                            BanqueService proxy = new BanqueWS().getBanqueServicePort();
                            double resultat = proxy.conversionEuroToDh(montant);
                %>
                            <div class="result">
                                <h3>Résultat :</h3>
                                <div class="result-value"><%= montant %> € = <%= String.format("%.2f", resultat) %> DH</div>
                            </div>
                <%
                        } catch (Exception e) {
                %>
                            <div class="result error">
                                <h3>Erreur :</h3>
                                <div class="result-value"><%= e.getMessage() %></div>
                            </div>
                <%
                        }
                    }
                %>
            </form>
        </div>
        
        <!-- Account Balance Section -->
        <div class="section">
            <h2>Consulter le Solde d'un Compte</h2>
            <form method="post" action="">
                <div class="form-group">
                    <label for="compteId">Numéro de Compte :</label>
                    <input type="number" id="compteId" name="compteId" placeholder="Entrez le numéro de compte" min="1">
                </div>
                <button type="submit" name="action" value="balance">Consulter Solde</button>
                
                <%
                    String compteIdStr = request.getParameter("compteId");
                    
                    if ("balance".equals(action) && compteIdStr != null && !compteIdStr.isEmpty()) {
                        try {
                            int compteId = Integer.parseInt(compteIdStr);
                            BanqueService proxy = new BanqueWS().getBanqueServicePort();
                            Compte compte = proxy.consulterCompte(compteId);
                            double solde = (compte != null) ? compte.getSolde() : 0.0;
                %>
                            <div class="result">
                                <h3>Solde du Compte :</h3>
                                <div class="result-value">Compte #<%= compteId %> : <%= String.format("%.2f", solde) %> DH</div>
                            </div>
                <%
                        } catch (NumberFormatException nfe) {
                %>
                            <div class="result error">
                                <h3>Erreur :</h3>
                                <div class="result-value">Veuillez entrer un numéro de compte valide.</div>
                            </div>
                <%
                        } catch (Exception e) {
                %>
                            <div class="result error">
                                <h3>Erreur :</h3>
                                <div class="result-value"><%= e.getMessage() %></div>
                            </div>
                <%
                        }
                    }
                %>
            </form>
        </div>
        
        <!-- List All Accounts Section -->
        <div class="section">
            <h2>Lister Tous les Comptes</h2>
            <form method="post" action="">
                <button type="submit" name="action" value="list">Afficher les Comptes</button>
                
                <%
                    if ("list".equals(action)) {
                        try {
                            BanqueService proxy = new BanqueWS().getBanqueServicePort();
                            List<Compte> comptes = proxy.listComptes();

                            if (comptes != null && !comptes.isEmpty()) {
                %>
                                <div class="result">
                                    <h3>Tous les Comptes :</h3>
                                    <div class="table-container">
                                        <table>
                                            <tr>
                                                <th>Code</th>
                                                <th>Date de Création</th>
                                                <th>Solde (DH)</th>
                                            </tr>
                <%
                                        for (Compte compte : comptes) {
                %>
                                            <tr>
                                                <td><%= compte.getCode() %></td>
                                                <td><%= compte.getDateCreation() != null ? compte.getDateCreation() : "N/A" %></td>
                                                <td><%= String.format("%.2f", compte.getSolde()) %></td>
                                            </tr>
                <%
                                        }
                %>
                                        </table>
                                    </div>
                                </div>
                <%
                            } else {
                %>
                                <div class="result">
                                    <h3>Information :</h3>
                                    <div class="result-value">Aucun compte trouvé.</div>
                                </div>
                <%
                            }
                        } catch (Exception e) {
                %>
                            <div class="result error">
                                <h3>Erreur :</h3>
                                <div class="result-value"><%= e.getMessage() %></div>
                            </div>
                <%
                        }
                    }
                %>
            </form>
        </div>
    </div>
</body>
</html>
