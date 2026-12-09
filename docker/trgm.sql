-- Trigram indexes for typo-tolerant place search (api/app/queries/places.ts fuzzySearch)
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE INDEX IF NOT EXISTS places_name_1_search_trgm_idx ON public.places USING gin (name_1_search gin_trgm_ops);
CREATE INDEX IF NOT EXISTS places_name_2_search_trgm_idx ON public.places USING gin (name_2_search gin_trgm_ops);
