<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class BonLivraison extends Model
{
    use HasFactory;

    protected $fillable = [
        'devis_id', 
        'client_id',
        'numero_bl', 
        'date_creation'
    ];

    protected $casts = [
        'date_creation' => 'date',
    ];

    // Relations
    public function devis()
    {
        return $this->belongsTo(Devis::class);
    }

    public function client()
    {
        return $this->belongsTo(Client::class);
    }

    // Auto-génération du numéro BL
    protected static function booted()
    {
        static::creating(function ($bl) {
            if (!$bl->numero_bl) {
                $year = now()->format('Y');
                $lastBL = BonLivraison::whereYear('created_at', $year)
                    ->orderBy('id', 'desc')
                    ->first();
                
                $nextNumber = $lastBL ? intval(substr($lastBL->numero_bl, -4)) + 1 : 1;
                $bl->numero_bl = 'BL-' . $year . '-' . str_pad($nextNumber, 4, '0', STR_PAD_LEFT);
            }
            
            if (!$bl->date_creation) {
                $bl->date_creation = now();
            }
        });
    }
}