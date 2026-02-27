<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Entreprise extends Model
{
    protected $fillable = [
        'nom', 
        'logo', 
        'adresse', 
        'ville', 
        'telephone_1', 
        'telephone_2',
        'email', 
        'ICE', 
        'RC', 
        'TVA', 
        'patente', 
        'CNSS', 
        'RIB', 
        'mentions_legales',
        'couleur_accent',
        'afficher_nombre_jours',      // ✅ Nouveau
        'afficher_date_evenement',    // ✅ Nouveau
    ];

    // ✅ Cast en boolean
    protected $casts = [
        'afficher_nombre_jours' => 'boolean',
        'afficher_date_evenement' => 'boolean',
    ];
}