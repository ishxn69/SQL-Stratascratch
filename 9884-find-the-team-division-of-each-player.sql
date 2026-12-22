select player.player_name, football_team.division 
from college_football_players as player
inner join 
college_football_teams as football_team
on player.id = football_team.id;
