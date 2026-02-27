import React, { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '@/contexts/AuthContext';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card';
import { useToast } from '@/hooks/use-toast';
import axios from 'axios';

interface EntrepriseConfig {
  id: number;
  nom: string;
  logo: string | null;
}

const Login: React.FC = () => {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [loading, setLoading] = useState(false);
  const [entreprise, setEntreprise] = useState<EntrepriseConfig | null>(null);
  const { login } = useAuth();
  const navigate = useNavigate();
  const { toast } = useToast();

  useEffect(() => {
    const fetchEntreprise = async () => {
      try {
        // ✅ URL directe sans authentification
        const response = await axios.get('http://localhost:8000/api/entreprise', {
          withCredentials: false, // ✅ Pas de cookies
          headers: {
            'Accept': 'application/json',
          }
        });
        
        console.log('✅ Entreprise chargée:', response.data);
        setEntreprise(response.data);
      } catch (error) {
        console.error('❌ Erreur chargement entreprise:', error);
      }
    };

    fetchEntreprise();
  }, []);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLoading(true);

    try {
      const success = await login(email, password);
      if (success) {
        toast({
          title: 'Connexion réussie',
          description: `Bienvenue sur ${entreprise?.nom || 'votre espace'}`,
        });
        navigate('/dashboard');
      } else {
        toast({
          title: 'Erreur de connexion',
          description: 'Email ou mot de passe incorrect',
          variant: 'destructive',
        });
      }
    } finally {
      setLoading(false);
    }
  };

  // ✅ URL directe pour le logo
  const logoUrl = entreprise?.logo 
    ? `http://localhost:8000${entreprise.logo}` 
    : '';
  const entrepriseName = entreprise?.nom || '';

  return (
    <div className="min-h-screen bg-background flex items-center justify-center p-4">
      <div className="w-full max-w-md animate-scale-in">
        <div className="flex flex-col items-center mb-8">
          {logoUrl && (
            <img 
              src={logoUrl} 
              alt={entrepriseName} 
              className="h-20 w-20 mb-4 object-contain"
            />
          )}
          {entrepriseName && (
            <h1 className="font-serif text-3xl font-bold text-foreground">
              {entrepriseName}
            </h1>
          )}
          <p className="text-muted-foreground mt-2">Agence événementielle & hôtesses</p>
        </div>

        <Card className="border-border/50 shadow-xl">
          <CardHeader className="text-center">
            <CardTitle className="text-xl">Connexion</CardTitle>
            <CardDescription>
              Connectez-vous pour accéder à votre espace
            </CardDescription>
          </CardHeader>
          <CardContent>
            <form onSubmit={handleSubmit} className="space-y-6">
              <div className="space-y-2">
                <Label htmlFor="email">Email</Label>
                <Input
                  id="email"
                  type="email"
                  placeholder="votre@email.com"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  required
                  className="bg-background"
                />
              </div>

              <div className="space-y-2">
                <Label htmlFor="password">Mot de passe</Label>
                <Input
                  id="password"
                  type="password"
                  placeholder="••••••••"
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  required
                  className="bg-background"
                />
              </div>

              <Button
                type="submit"
                className="w-full"
                disabled={loading}
              >
                {loading ? 'Connexion...' : 'Se connecter'}
              </Button>
            </form>
          </CardContent>
        </Card>

        {entrepriseName && (
          <p className="text-center text-sm text-muted-foreground mt-6">
            © 2026 {entrepriseName}. Tous droits réservés.
          </p>
        )}
      </div>
    </div>
  );
};

export default Login;