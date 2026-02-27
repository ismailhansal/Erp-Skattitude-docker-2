<?php

namespace App\Http\Controllers\Pdf;

use App\Http\Controllers\Controller;
use App\Models\Devis;
use App\Models\BonLivraison;
use App\Models\Entreprise;
use PDF;

class BonLivraisonPdfController extends Controller
{
    public function download(Devis $devis)
    {
        // Charger les relations
        $devis->load(['client', 'lignes']);

        // Créer ou récupérer le BL existant
        $bonLivraison = BonLivraison::firstOrCreate(
            ['devis_id' => $devis->id],
            ['client_id' => $devis->client_id]
        );

        // Récupérer la config entreprise
        $config = Entreprise::first();

        // Générer le PDF
        $pdf = PDF::loadView('pdf.bon-livraison', [
            'devis' => $devis,
            'bonLivraison' => $bonLivraison,
            'config' => $config,
            'client' => $devis->client,
        ]);

        // Nettoyer le numéro pour le nom du fichier
        $numeroClean = preg_replace('/[\/\\\\]/', '-', $bonLivraison->numero_bl);

        // Télécharger le PDF
        return $pdf->download("bon-livraison-{$numeroClean}.pdf");
    }
}