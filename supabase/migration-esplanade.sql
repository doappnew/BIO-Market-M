-- Esplanade : publications marketing (accroches, pensées, promos)
create table if not exists marketing_posts (
  id uuid primary key default gen_random_uuid(),
  kind text not null default 'accroche' check (kind in ('accroche','pensee','promo')),
  title text not null,
  body text,
  image_url text,
  link text,
  position int not null default 0,
  active boolean not null default true,
  created_at timestamptz not null default now()
);
alter table marketing_posts enable row level security;

insert into marketing_posts (kind, title, body, image_url, link, position)
select * from (values
 ('accroche','Du champ à votre porte','Vivriers frais, produits bio, engrais naturels et machines : tout l''agricole au même endroit.','/photos/esplanade-arbre.jpg','/categories',1),
 ('accroche','Le bio, ça commence par la terre','Nourrissez votre sol avec du compost et des engrais biologiques.','/photos/engrais-gant.jpg','/categories?s=engrais',2),
 ('accroche','Louez la puissance, gardez vos économies','Tracteurs et outils de travail du sol à la journée : demandez un devis.','/photos/machines-flotte.jpg','/categories?s=machines&l=location',3),
 ('accroche','Le marché frais, sans quitter votre champ','Tomates, igname, légumes et condiments livrés chez vous.','/photos/marche-2.jpg','/categories?s=vivriers',4),
 ('pensee','La terre rend toujours ce qu''on lui donne.',null,null,null,5),
 ('pensee','Un sol vivant, c''est une récolte qui dure.',null,null,null,6),
 ('pensee','Semez aujourd''hui : vos enfants mangeront demain.',null,null,null,7),
 ('pensee','Le bon outil au bon moment fait gagner toute une saison.',null,null,null,8),
 ('promo','Panier bio de la semaine','Légumes de saison, directement des producteurs.','/photos/bio-panier.jpg','/categories?s=bio',9)
) as v(kind,title,body,image_url,link,position)
where not exists (select 1 from marketing_posts);

