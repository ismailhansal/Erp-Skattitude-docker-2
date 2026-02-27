<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Entreprise;
use Illuminate\Http\Request;

class EntrepriseController extends Controller
{
    // GET /api/entreprise - Récupérer la config (un seul enregistrement)
    public function index()
    {
        $entreprise = Entreprise::first();
        
        // Si aucune entreprise n'existe, retourner un objet vide avec structure
        if (!$entreprise) {
            return response()->json([
                'id' => null,
                'nom' => '',
                'logo' => null,
                'adresse' => '',
                'ville' => '',
                'telephone_1' => '',
                'telephone_2' => '',
                'email' => '',
                'ICE' => '',
                'RC' => '',
                'TVA' => '',
                'patente' => '',
                'CNSS' => '',
                'RIB' => '',
                'couleur_accent' => '#a06464',
                'afficher_nombre_jours' => true,      // ✅ Valeur par défaut
                'afficher_date_evenement' => true,    // ✅ Valeur par défaut
            ]);
        }
        
        return response()->json($entreprise);
    }

    // POST /api/entreprise - Créer ou mettre à jour l'entreprise (un seul enregistrement)
    public function store(Request $request)
    {
        // Validation
        $data = $request->validate([
            'nom' => 'required|string',
            'logo' => 'nullable|string',
            'adresse' => 'nullable|string',
            'ville' => 'nullable|string',
            'telephone_1' => 'nullable|string',
            'telephone_2' => 'nullable|string',
            'email' => 'nullable|email',
            'ICE' => 'nullable|string',
            'RC' => 'nullable|string',
            'TVA' => 'nullable|string',
            'patente' => 'nullable|string',
            'CNSS' => 'nullable|string',
            'RIB' => 'nullable|string',
            'couleur_accent' => 'nullable|string',
            'afficher_nombre_jours' => 'nullable|boolean',      // ✅ Nouveau
            'afficher_date_evenement' => 'nullable|boolean',    // ✅ Nouveau
        ]);

        // Vérifier si une entreprise existe déjà
        $entreprise = Entreprise::first();
        
        if ($entreprise) {
            // Si elle existe, la mettre à jour
            $entreprise->update($data);
            return response()->json($entreprise, 200);
        } else {
            // Sinon, créer une nouvelle entreprise
            $entreprise = Entreprise::create($data);
            return response()->json($entreprise, 201);
        }
    }

    // PUT /api/entreprise/{id} - Mettre à jour l'entreprise
    public function update(Request $request, $id)
    {
        $entreprise = Entreprise::findOrFail($id);

        $data = $request->validate([
            'nom' => 'sometimes|required|string',
            'logo' => 'nullable|string',
            'adresse' => 'nullable|string',
            'ville' => 'nullable|string',
            'telephone_1' => 'nullable|string',
            'telephone_2' => 'nullable|string',
            'email' => 'nullable|email',
            'ICE' => 'nullable|string',
            'RC' => 'nullable|string',
            'TVA' => 'nullable|string',
            'patente' => 'nullable|string',
            'CNSS' => 'nullable|string',
            'RIB' => 'nullable|string',
            'couleur_accent' => 'nullable|string',
            'afficher_nombre_jours' => 'nullable|boolean',      // ✅ Nouveau
            'afficher_date_evenement' => 'nullable|boolean',    // ✅ Nouveau
        ]);

        $entreprise->update($data);
        return response()->json($entreprise);
    }

    // DELETE /api/entreprise/{id} - Supprimer l'entreprise
    public function destroy($id)
    {
        $entreprise = Entreprise::findOrFail($id);
        $entreprise->delete();
        return response()->json(['message' => 'Entreprise supprimée avec succès']);
    }

    // POST /api/entreprise/upload-logo - Upload du logo
    public function uploadLogo(Request $request)
    {
        $request->validate([
            'logo' => 'required|image|mimes:jpeg,png,jpg,gif|max:2048',
        ]);

        try {
            $entreprise = Entreprise::first();

            if (!$entreprise) {
                return response()->json([
                    'message' => 'Configuration entreprise introuvable. Veuillez d\'abord créer votre entreprise.'
                ], 404);
            }

            // Chemin du dossier uploads dans Backend/
            $uploadPath = base_path('uploads');
            
            // Créer le dossier s'il n'existe pas
            if (!file_exists($uploadPath)) {
                mkdir($uploadPath, 0755, true);
            }

            // Supprimer l'ancien logo s'il existe
            $oldLogoPath = $uploadPath . '/logo.jpg';
            $oldLogoPng = $uploadPath . '/logo.png';
            $oldLogoGif = $uploadPath . '/logo.gif';
            
            if (file_exists($oldLogoPath)) unlink($oldLogoPath);
            if (file_exists($oldLogoPng)) unlink($oldLogoPng);
            if (file_exists($oldLogoGif)) unlink($oldLogoGif);

            // Récupérer l'extension du fichier uploadé
            $file = $request->file('logo');
            $extension = $file->getClientOriginalExtension();
            
            // Toujours nommer le fichier "logo" + extension
            $filename = 'logo.' . $extension;
            
            // Déplacer le fichier vers Backend/uploads/
            $file->move($uploadPath, $filename);

            // Mettre à jour la BDD avec le chemin relatif
            $entreprise->logo = '/uploads/' . $filename;
            $entreprise->save();

            return response()->json([
                'message' => 'Logo uploadé avec succès',
                'logo' => $entreprise->logo,
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'message' => 'Erreur lors de l\'upload du logo',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}