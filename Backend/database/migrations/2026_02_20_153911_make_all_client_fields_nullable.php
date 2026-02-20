<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('clients', function (Blueprint $table) {
            // Rendre TOUS les champs nullable (sauf nom_societe si tu veux le garder obligatoire)
            $table->string('adresse')->nullable()->change();
            $table->string('ville')->nullable()->change();
            $table->string('pays')->nullable()->change();
            $table->string('ice')->nullable()->change();
            $table->string('telephone')->nullable()->change();
            $table->string('email')->nullable()->change();
            
            // Si tu veux aussi rendre nom_societe nullable :
            // $table->string('nom_societe')->nullable()->change();
        });
    }

    public function down(): void
    {
        Schema::table('clients', function (Blueprint $table) {
            $table->string('adresse')->nullable(false)->change();
            $table->string('ville')->nullable(false)->change();
            $table->string('pays')->nullable(false)->change();
            $table->string('ice')->nullable(false)->change();
            $table->string('telephone')->nullable(false)->change();
            $table->string('email')->nullable(false)->change();
        });
    }
};