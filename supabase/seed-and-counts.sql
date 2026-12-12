-- Add event capacity counts and sample events for the public demo.
alter table public.events add column if not exists attendees integer not null default 0 check (attendees >= 0);

create or replace function public.refresh_event_attendee_count()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  changed_event_id uuid := coalesce(new.event_id, old.event_id);
begin
  update public.events
    set attendees = (select count(*) from public.registrations where event_id = changed_event_id)
    where id = changed_event_id;
  return coalesce(new, old);
end;
$$;

drop trigger if exists registrations_refresh_event_count on public.registrations;
create trigger registrations_refresh_event_count
after insert or delete on public.registrations
for each row execute function public.refresh_event_attendee_count();

insert into public.events (id,title,category,event_date,event_time,location,description,capacity,attendees,tone,image,host)
values
('00000000-0000-4000-8000-000000000001','The Sunday Market','Community','2026-12-20','10:00','Cubbon Park, Bengaluru','Good coffee, local makers and the kind of Sunday you wish would last longer.',80,0,'market','','Sunday Social Club'),
('00000000-0000-4000-8000-000000000002','Golden Hour Sessions','Music','2026-12-19','17:30','The Terrace, Indiranagar','An intimate rooftop set as the city slows down and the sky turns gold.',60,0,'music','','After Hours'),
('00000000-0000-4000-8000-000000000003','Pasta, Slowly','Food & Drink','2026-12-22','19:00','Casa Verde, Koramangala','Roll fresh pasta by hand, share a table, and stay for one more story.',18,0,'food','','Table For All'),
('00000000-0000-4000-8000-000000000004','Little Art, Big Feelings','Arts & Culture','2026-12-23','16:00','Museum of Art, Vasanth Nagar','An easy-going afternoon of colour, collage and making things just because.',32,0,'art','','Open Studio'),
('00000000-0000-4000-8000-000000000005','Sunday Slow Flow','Wellness','2026-12-27','08:30','Lalbagh Botanical Garden','A gentle outdoor yoga practice for every body. Mats, tea and sunshine included.',35,0,'wellness','','Good Morning Club'),
('00000000-0000-4000-8000-000000000006','Stories Around The Table','Community','2026-12-28','18:30','The Courtyard, Jayanagar','Bring a story, meet a stranger, leave with a few new favourites.',24,0,'community','','Gather Round')
on conflict (id) do update set attendees = excluded.attendees;



