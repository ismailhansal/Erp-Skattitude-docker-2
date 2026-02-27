<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <style>
        @page { margin: 20mm; }

        body {
            font-family: "Times New Roman", serif;
            font-size: 14px;
            color: #111;
            line-height: 1.4;
        }

        .header {
            margin-bottom: 20px;
            border-top: 1px solid #000;
            padding-bottom: 10px;
        }

        .company-name {
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .bl-title {
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 5px;
            color: #e74c3c; /* Rouge pour différencier du devis */
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 60px;
        }

        th, td {
            border: none;
            border-bottom: 1px solid #ddd;
            padding: 8px 6px;
            text-align: center;
        }

        th {
            background: transparent;
            font-weight: bold;
            border-bottom: 2px solid #000;
        }
        
        tbody tr:last-child td {
            border-bottom: 2px solid #000;
        }

        .description-col {
            text-align: left;
            width: 50%;
        }

        .footer {
            position: fixed;
            bottom: 15px;
            font-size: 9px;
            width: 100%;
            border-top: 1px solid #ddd;
            padding-top: 5px;
            text-align: center;
        }

        .separator {
            margin: 15px 0;
            border-top: 1px solid #ddd;
        }

        .logo-and-company {
            display: table;
            width: 100%;
            margin-bottom: 15px;
        }
        
        .logo-container {
            display: table-cell;
            width: 150px;
            vertical-align: top;
        }
        
        .logo-container img {
            max-width: 120px;
            max-height: 80px;
            display: block;
        }
        
        .company-info {
            display: table-cell;
            text-align: right;
            vertical-align: top;
            padding-left: 20px;
        }
        
        .company-info div {
            margin: 2px 0;
        }
        
        .client-container {
            border-top: 1px solid #000;
            padding-top: 10px;
            margin-top: 10px;
            text-align: right;
        }
        
        .client-container div {
            margin: 2px 0;
        }
        
        .bl-info-section {
            margin-top: 20px;
        }
        
        .bl-info-section div {
            margin: 5px 0;
        }

        .signature-section {
            margin-top: 60px;
            display: table;
            width: 100%;
        }

        .signature-box {
            display: table-cell;
            width: 50%;
            text-align: center;
            padding: 20px;
        }

        .signature-line {
            border-top: 1px solid #000;
            margin-top: 60px;
            padding-top: 5px;
        }
    </style>
</head>
<body>

<!-- EN-TÊTE PRINCIPAL -->
<div class="header">
    <div class="logo-and-company">
        <div class="logo-container">
            <img src="{{ $config->logo }}" alt="Logo">
        </div>
        
        <div class="company-info">
            <div class="company-name">{{ $config->nom }}</div>
            <div>{{ $config->adresse }}</div>
            <div>{{ $config->ville }}</div>
            <div>{{ $config->telephone_1 }} @if($config->telephone_2) - {{ $config->telephone_2 }} @endif</div>
        </div>
    </div>
    
    <div class="client-container">
        <div>{{ strtoupper($client->nom_societe) }}</div>
        <div>{{ $client->adresse ?? '' }}</div>
        <div>{{ strtoupper($client->ville ?? '') }}</div>
    </div>
</div>

<!-- Informations du BL -->
<div class="bl-info-section">
    <div class="bl-title">BON DE LIVRAISON N° {{ $bonLivraison->numero_bl }}</div>
    <div><strong>Date de création :</strong> {{ $bonLivraison->date_creation->format('d/m/Y') }}</div>
    <div><strong>Devis associé :</strong> {{ $devis->numero_devis }}</div>
    @if($devis->date_evenement)
    <div><strong>Date de l'événement :</strong> {{ \Carbon\Carbon::parse($devis->date_evenement)->format('d/m/Y') }}</div>
    @endif
</div>

<!-- SEPARATEUR -->
<div class="separator"></div>

<!-- TABLEAU DES LIGNES -->
<table>
    <thead>
        <tr>
            <th class="description-col">Description</th>
            <th>Quantité</th>
            <th>Nbr jours</th>
            <th>Remarques</th>
        </tr>
    </thead>
    <tbody>
        @foreach($devis->lignes as $ligne)
        <tr>
            <td class="description-col">{{ $ligne->description }}</td>
            <td>{{ number_format($ligne->quantite, 0, ',', ' ') }}</td>
            <td>{{ number_format($ligne->nombre_jours, 0, ',', ' ') }}</td>
            <td>-</td>
        </tr>
        @endforeach
    </tbody>
</table>

<!-- SECTION SIGNATURES -->
<div class="signature-section">
    <div class="signature-box">
        <strong>Signature du livreur</strong>
        <div class="signature-line"></div>
    </div>
    <div class="signature-box">
        <strong>Signature du client</strong>
        <div class="signature-line"></div>
    </div>
</div>

<!-- FOOTER LEGALES -->
<div class="footer">
    <div>
        RC: {{ $config->RC ?? '383287' }} - 
        PATENTE: {{ $config->patente ?? '53601318' }} - 
        No TVA: {{ $config->TVA ?? '36366697' }} - 
        ICE: {{ $config->ICE ?? '003216889000028' }} - 
        CNSS: {{ $config->CNSS ?? '4658777' }}
    </div>
</div>

</body>
</html>