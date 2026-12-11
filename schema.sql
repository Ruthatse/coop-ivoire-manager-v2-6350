-- Création des tables pour CoopIvoire Manager

-- Table des membres
CREATE TABLE IF NOT EXISTS members (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()),
    name TEXT NOT NULL,
    role TEXT NOT NULL,
    phone TEXT
);

-- Table des stocks
CREATE TABLE IF NOT EXISTS stocks (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()),
    item_name TEXT NOT NULL,
    quantity NUMERIC DEFAULT 0,
    unit TEXT
);

-- Table des finances
CREATE TABLE IF NOT EXISTS finance (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()),
    type TEXT CHECK (type IN ('income', 'expense')),
    amount NUMERIC NOT NULL,
    description TEXT
);

-- Activer l'accès public pour la démo (Attention: à restreindre en production)
ALTER TABLE members ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public Access" ON members FOR ALL USING (true) WITH CHECK (true);

ALTER TABLE stocks ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public Access" ON stocks FOR ALL USING (true) WITH CHECK (true);

ALTER TABLE finance ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public Access" ON finance FOR ALL USING (true) WITH CHECK (true);