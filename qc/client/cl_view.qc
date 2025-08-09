void SetAreaConnectionsAsVisible(float areanum) =
{
	local float count, connectionnum;
	local entity area, nextarea, e;

	for(area = list_areavisibilityextensionchain; area; area = nextarea)
	{
		nextarea = area.areavisibilityextensionchain;
		AreaVisibilityExtensionChain_Remove(area);
	}
	
	for(area = list_areachain; area; area = area.areachain)
	{
		area.inchain = 2;
		area.drawarea = false;
		
		if(area.area_areanum == visibletiles_inside_areanum)
		{
			area.drawarea = true;
			continue;
		}
			
		for(count = 0; count < area.numconnections; count+=1)
		{
			connectionnum = area.connection[count];
			if(connectionnum == areanum)
			{
				area.drawarea = true;
				
				if(area.numtilesforarea == 1)
					AreaVisibilityExtensionChain_Add(area);
				
				break;
			}
		}
	}
	
	for(area = list_areachain; area; area = area.areachain)
	{
		for(count = 0; count < area.numconnections && !area.drawarea; count+=1)
		{
			connectionnum = area.connection[count];
			for(e = list_areavisibilityextensionchain; e; e = e.areavisibilityextensionchain)
			{
				if(connectionnum == e.area_areanum)
				{
					area.drawarea = true;
					break;
				}
			}
		}
	}
}

void UpdateTileVisibility() =
{
	local vector org, dist;
	local entity tile;
	
	org_x = floor((player_ent.origin_x+grid_roomwidth*0.5)/grid_roomwidth)*grid_roomwidth;
	org_y = floor((player_ent.origin_y+grid_roomwidth*0.5)/grid_roomwidth)*grid_roomwidth;
	org_z = floor(player_ent.origin_z/grid_roomheight)*grid_roomheight;
	
	dist = org - visibletiles_inside_org;
//	if(dist*dist > 0)
	for(tile = findradius(org, 1); tile; tile = tile.chain)
	{
		if(tile.class != CLASS_ROOM)
			continue;
	
		dist = tile.origin - org;
		if(dist*dist <= 1)
		{
	//		if(tile.tile_areanum != visibletiles_inside_areanum)
	//			SetAreaConnectionsAsVisible(tile.tile_areanum);
		
			visibletiles_inside_areanum = tile.tile_areanum;
			visibletiles_inside_org = org;
			visibletiles_inside_fog = tile.tile_room_fog;
			
			if(!visibletiles_inside_fog)
			if(tile.tile_room_category & ROOM_CATEGORY_SURFACE)
				visibletiles_inside_fog = FOG_SURFACE;//insidesurfacetile = true;
//			else
//				insidesurfacetile = false;
			
	//		print("areanum: ");print(ftos(visibletiles_inside_areanum));print(" - org: ");print(vtos(visibletiles_inside_org));print("\n");
			
			SetAreaConnectionsAsVisible(visibletiles_inside_areanum);
							
			break;
		}
	}
}

void R_UpdateVelocityChain() =
{
	local entity e;
	local float gravity, drift, drift_speed, dspeed, len, vellen, updatetilt, nextvelsub, skipstage0thisframe, skipstage1thisframe, skipstage2thisframe, vftime, ftime, escale;
	local vector vel, veldiff, drift_ofs, drift_vel, newvelorg, tiltang, moveofs, movedist, dist, maxdist, appliedvel, parentorg, ofs, ang, org, ofsang;
	
	if(!frametime)
		return;
	
	gravity = 800;
	drift_speed = 200;
	
//	drift_speed = min(1, drift_speed*frametime);
	
	for(e = list_velocitychain; e; e = e.velocitychain)
	{
		drift_vel = '0 0 0';
		drift = false;
		vel = e.velocity;
		skipstage0thisframe = false;
		skipstage1thisframe = false;
		skipstage2thisframe = false;
		escale = 0;
		
		if(e.class == CLASS_PLAYER)
		{
			vel = '0 0 0';
//		if(e.class == CLASS_PLAYER)
		//	if(e.updaterate <= 0.1 || e.lastorigin_ofs == '0 0 0')
		//	{
			//	veldiff = e.realorigin - e.origin;
			//	if(veldiff_z > 0)
			//		veldiff_z = veldiff_z*1.5;
			//	vel = pmove_vel + veldiff;
			//	e.velocity = vel;
			//	vel = pmove_vel;// + e.push_ofs;

			//	if(!vel_z)
			//	if(e.velocity_z)
			//		print("bla!\n");
				
						/*	if(time < e.vel_movetime)
			{
				dist = (e.origin+vel*frametime)-e.realorigin;
				maxdist = vel*1.2;
				if(dist*dist > maxdist*maxdist)
					vel = (e.realorigin - e.origin)*(1/(e.vel_movetime-time));//*(1/frametime);
			}*/
				
		//	}			

		/*	if(time < e.vel_movetime)
			{
				dist = (e.origin+vel*frametime)-e.realorigin;
				maxdist = vel*1.2;
				if(dist*dist > maxdist*maxdist)
					vel = (e.realorigin - e.origin)*(1/(e.vel_movetime-time));//*(1/frametime);
			}*/
			if(!e.vel_stopped)
			{
				if(e.velstage < 0)
				{
					vel = e.velocity_previous;
					appliedvel = vel;
					maxdist = e.origin_previous-e.origin;
					dist = vel*frametime;
					if(maxdist*maxdist <= dist*dist)
					{
						e.velstage = 0;
						e.origin = e.origin_previous;
						vel = '0 0 0';
						
					//	if(maxdist*maxdist == dist*dist)
					
					if(/*normalize(e.velocity_previous) == normalize(e.velocity_current) &&*/ (maxdist*maxdist != dist*dist))
						nextvelsub = vlen(maxdist)/vlen(dist);
					else					
						skipstage0thisframe = true;
						
					//	nextvelsub = vlen(maxdist)/vlen(dist);
			//			print("pop1\n");
					}				
			//		else
			//			print("A\n");
				}
			
				if(e.velstage == 0)
				if(!skipstage0thisframe)
				{
					vel = e.velocity_current*(1-nextvelsub);
					appliedvel = vel;
					nextvelsub = 0;
					maxdist = e.origin_current-e.origin;
					dist = vel*frametime;
				//	print(ftos(vlen(maxdist)));print("> ? ");print(ftos(vlen(vel)));print("\n");
					if(maxdist*maxdist <= dist*dist)
					{
						e.velstage = 1;
						e.origin = e.origin_current;
						vel = '0 0 0';
					//	nextvelsub = vlen(maxdist)/vlen(dist);
					
					//	if(maxdist*maxdist == dist*dist)
					
					if(/*normalize(e.velocity_current) == normalize(e.velocity_next) &&*/ (maxdist*maxdist != dist*dist))
						nextvelsub = vlen(maxdist)/vlen(dist);
					else
						skipstage1thisframe = true;
			//			print("pop2\n");
					}
			//		else
			//			print("B\n");
				}
				
				if(e.velstage == 1)
				if(!skipstage1thisframe)
				{
					
					vel = e.velocity_next*(1-nextvelsub);
					appliedvel = vel;
				//	if(e.origin_next == e.origin_current)
						maxdist = e.origin_next-e.origin;
				//	else
				//		maxdist = (e.origin_next + vel*0.1)-e.origin;
					
					dist = vel*frametime;
					if(maxdist*maxdist <= dist*dist)
					{
						e.origin = e.origin_next;
			//			print("stopped or using prediction(D)\n");
						e.velstage = 2;
						vel = '0 0 0';//maxdist*(1/frametime);
					//	nextvelsub = vlen(maxdist)/vlen(dist);
						
					//	if(maxdist*maxdist == dist*dist)
					
					if(/*normalize(e.velocity_next) == normalize(e.velocity_next_predict) &&*/ (maxdist*maxdist != dist*dist) && !e.velocity_stopping)
						nextvelsub = vlen(maxdist)/vlen(dist);
					else					
					{
						e.vel_stopped = true;
						skipstage2thisframe = true;
						}
					}
			//		else
			//		print("C\n");
				}
			
				if(e.velstage == 2)
				if(!skipstage2thisframe)
				if(e.origin_next != e.origin_current)
				{
					if(e.updaterate > 0.1 || frametime > 0.1)
						vel = '0 0 0';
					else
					{
						ftime = max(frametime, e.updaterate);
						vel = e.velocity_next_predict*(1-nextvelsub);
						vftime = 0.1;
						if(ftime >= 0.025)
							vftime = vftime - 0.1*((ftime-0.025)/(0.1-0.025));//max(0, 0.1-max(e.updaterate, frametime));
						maxdist = (e.origin_next + vel*vftime)-e.origin;
						vel = vel*0.5;
						appliedvel = vel;
						dist = vel*frametime;
						if(maxdist*maxdist <= dist*dist)
						{
							e.origin = e.origin_next + vel*vftime;
				//			print("stopped at max prediction dist\n");
						//	e.velstage = 3;
							vel = '0 0 0';//maxdist*(1/frametime);
						//	e.vel_stopped = true;
						}
				//		else
				//		print("D\n");
					}
				}
		//	e.lastvelused = vel*(1/(1-nextvelsub));
		//	print(ftos(vlen(appliedvel)*(1/(1-nextvelsub))));print(" :vel\n");
			}
			
		//	e.angles = input_angles;
		//	e.angles_x = e.angles_x*-1;
		//	e.angles_x = -15;
		//	e.angles_z = 45;
		}

		if(e.scaled_tag_entity)
		{
			if(e.scaled_tag_entity.entscale)
				escale = e.scaled_tag_entity.entscale;
			else
				escale = 1;
		
			parentorg = e.scaled_tag_entity.origin;
			parentorg_z += e.scaled_tag_entity.mins_z;
			
			newvelorg = gettaginfo(e.scaled_tag_entity, e.scaled_tag_index);
			newvelorg = parentorg + (newvelorg-parentorg)*escale;
		}
		else
		{
			moveofs = vel*frametime;
			newvelorg = e.origin + moveofs;
		}
		
	/*	if(e.vel_movetime)
		if(time >= e.vel_movetime)
		{
			e.velocity = '0 0 0';
			tiltang = '0 0 0';
			newvelorg = e.origin;		
			drift_ofs = e.realorigin-e.origin;
			len = max(0, vlen(drift_ofs)-1);
			dspeed = 0.01+drift_speed*(len/64)*frametime;
			if(dspeed*dspeed < drift_ofs*drift_ofs)
				drift_vel = normalize(e.realorigin-newvelorg)*dspeed;
			else
			{
				newvelorg = e.realorigin;
				e.vel_movetime = 0;
			}
		}*/
		
		if(e.avelocity != '0 0 0')
			e.angles = e.angles + e.avelocity*frametime;
			
		if(!e.bodyparticletype)
			e.origin = newvelorg + drift_vel;
	}
}

void SpawnShaker(vector org, vector inf, float shakeinten) =
{
	local entity shaker;
	
	shaker = spawn();
	shaker.origin = org;
	shaker.shake_time = time;
	shaker.shake_info = inf;
	shaker.shake_intensity = shakeinten;
	ShakeChain_Add(shaker);
}

void ShakeView() =
{
	local entity e, nexte;
	local float time_passed, dist, shake_inten, shake_add, distfactor;
	
	if(view_shake_time > time)
		return;
	
	for(e = list_shakechain; e; e = nexte)
	{
		nexte = e.shakechain;
		
		dist = vlen((pmove_org+'0 0 22')-e.origin);
		
		if(dist <= e.shake_info_z)
		{
			distfactor = dist/e.shake_info_z;
		
			time_passed = time - e.shake_time;
				
			if(time_passed < e.shake_info_x)
				shake_add = (time_passed/e.shake_info_x)*e.shake_intensity*distfactor;
			else
			{
				time_passed = time - (e.shake_time+e.shake_info_x);
				shake_add = e.shake_intensity - ((time_passed/e.shake_info_y)*e.shake_intensity*distfactor);
			}
			
			shake_inten += shake_add;
		}
		
		if(time >= e.shake_time + e.shake_info_x + e.shake_info_y)
			Remove(e);
	}
	
	if(shake_inten)
	{
		view_shake_ofs = randomvec()*shake_inten*0.001;
		
	//	view_shake_ofs_x = random()*shake_intensity*0.001;
	//	view_shake_ofs_y = random()*shake_intensity*0.001;
	//	view_shake_ofs_z = random()*shake_intensity*0.001;
		
		
		view_shake_time = time+1/30;
	}
	else
	if(view_shake_time)
	{
		view_shake_ofs = '0 0 0';
		view_shake_time = 0;
	}
}

vector TiltView(vector ang) =
{
	local float tiltspeed, tiltdir;
	tiltspeed = cvar("mousetilt");
	
	if(tiltspeed)
	{
		if(tiltview & 1)
			viewtilt -= tiltspeed*frametime;
		if(tiltview & 2)
			viewtilt += tiltspeed*frametime;
		
		if(!tiltview)
		if(viewtilt != 0)
		{
			if(viewtilt > 0)
				viewtilt -= min(viewtilt, tiltspeed*frametime);
			else
				viewtilt += min(viewtilt*-1, tiltspeed*frametime);
		}
		
		ang_z = viewtilt;
	}
	else
		ang_z = player_ent.angles_z;
		
	return ang;
}

vector StrafeTiltView(vector viewang) =
{
	local float cl_rollangle, cl_divspeed;
	cl_rollangle = cvar("cl_rollangle");// * 4;
	cl_divspeed = 1 / cvar("cl_rollspeed");	
	
	makevectors(input_angles);
	viewang_z = bound(-1, pmove_vel * v_right * cl_divspeed, 1) * cl_rollangle;		
	
	return viewang;
}

float	pp_skipinitialblur;
float	pp_beatnum_last;
float	pp_totalblur;
float	pp_healthblurprogress;
float	pp_healthblur;
float	pp_healthblur_target;
float	pp_healthblur_rate;
float	pb_healthblurpulsetime;
float	pb_healthblurpulsetime_target;
float	pb_healthblurpulsetime_rate;
vector	pp_deathsobel;

void GetClientStats() =
{
	local float stat;

	health_cur = max(0, getstati(STAT_HEALTH));
	health_max = getstati(STAT_HEALTH_MAX);
	mana_cur = max(0, getstati(STAT_MANA));
	mana_max = getstati(STAT_MANA_MAX);
	sp_intensity = getstatf(STAT_SPELL_INTENSITY);	

	death_time = getstatf(STAT_DEATHTIME);
	
	vwep_targetofs_x = getstatf(STAT_VWEPOFSX);
	vwep_targetofs_y = getstatf(STAT_VWEPOFSY);
	vwep_targetofs_z = getstatf(STAT_VWEPOFSZ);
	
	blurtime_start = getstatf(STAT_BLURTIME_START);
	blurtime = getstatf(STAT_BLURTIME);
	blurintensity_start = getstati(STAT_BLURINTENSITY_START);
	
	reticleflags = getstati(STAT_RETICLEFLAGS);
	
	drawinfo_worlditem_time = getstatf(STAT_WORLDITEM_TIME);
	drawinfo_worlditem_type = getstati(STAT_WORLDITEM_TYPE);
	drawinfo_worlditem_variant = getstati(STAT_WORLDITEM_VARIANT);
	drawinfo_worlditem_stack = getstati(STAT_WORLDITEM_STACK);
	
	spellrunes_control = getstati(STAT_RUNEFLAGS_CONTROL);
	spellrunes_fork = getstati(STAT_RUNEFLAGS_FORK);
	spellrunes_element = getstati(STAT_RUNEFLAGS_ELEMENT);
	
/*	stat = getstatf(STAT_HEALTHBLURDECREASETIME_TIME);
	if(stat != blur_healthblurdecreasetime_time)
	{
		blur_healthblurdecreasetime_time  = stat;
		blur_healthblurdecreasetime = getstatf(STAT_HEALTHBLURDECREASETIME);
	
		pp_healthblur = 3;
		pb_healthblurpulsetime = 0.6;
		pp_healthblur_rate = -3/blur_healthblurdecreasetime;
		pb_healthblurpulsetime_rate = 0.4/blur_healthblurdecreasetime;
	}*/
}

void PostProcess_Blur_ClearValues() =
{
	pp_skipinitialblur = true;
	pp_beatnum_last = 0;
	pp_totalblur = 0;
	pp_healthblurprogress = 0;
	pp_healthblur = 0;
	pp_healthblur_target = 0;
	pp_healthblur_rate = 0;
	pb_healthblurpulsetime = 1;
	pb_healthblurpulsetime_target = 1;
	pb_healthblurpulsetime_rate = 0;
}

void PostProcess_Blur() =
{
	local float beatnum, blurintensity, timeleft, timetotal, blurbuildtime, healthblur, healthblurratio, healthblurpulsetime, beat1timeratio, healthblurprogress, beat2timeratio, healthblurprogress_speed, healthblurhealthaffectedmin, healthblurhealthaffectedmax, healthblurmax, healthpulselengthmin, healthpulselengthmax, healthblurincreasetime, healthblurdecreasetime, totalblur;
	local string s, soundname;
	
	// DAMAGE BLUR START
	blurbuildtime = 0.2;
	
	if(blurtime_start != pp_blurtime_start)
	{
		pp_blurtime_build = time+(1-(blurintensity/blurintensity_start))*blurbuildtime;
		pp_blurtime_start = blurtime_start;
	}
	
	if(time < pp_blurtime_build)
	{
		timeleft = pp_blurtime_build-time;
		timetotal = blurbuildtime;
		blurintensity = (1-(timeleft/timetotal))*blurintensity_start;
	}
	else
	if(time <= blurtime)
	{
		timeleft = blurtime-time;
		timetotal = blurtime-pp_blurtime_build;
		blurintensity = (timeleft/timetotal)*blurintensity_start;
	}
	// DAMAGE BLUR END
	
	if(health_cur > 0)
	{
		// LOW HEALTH BLUR START
		healthblurhealthaffectedmin = 0.1;		// effect intensity stops increasing below this % of max health
		healthblurhealthaffectedmax = 0.666;		// effect does not happen above this % of max health
		healthblurmax = 10;						// maximum blur at minimum affected health
		healthpulselengthmin = 0.3;				// length of heartbeat pulse at min affected health	
		healthpulselengthmax = 1;				// length of heartbut puse at max affected health
		healthblurincreasetime = 0.2;			// time it takes to increase blur to new value when health decreases
		healthblurdecreasetime = 24;			// time it takes to fully decrease blur when health increases the full range
		beat1timeratio = 0.333;					// end of first heartbeat, starting at 0
		beat2timeratio = 0.666;					// end of 2nd heartbeat starting at end of first heartbeat

	//	if(pp_healthblurprogress <= 0)
		
	//	if(time <= blur_healthblurdecreasetime_time)
	//		healthblurdecreasetime = blur_healthblurdecreasetime;
		
		healthblurratio = bound(healthblurhealthaffectedmin, (health_cur-health_max*healthblurhealthaffectedmin)/(health_max*(healthblurhealthaffectedmax-healthblurhealthaffectedmin)), 1);		
		healthblur = (1-healthblurratio)*healthblurmax;
		healthblurpulsetime = healthpulselengthmin + healthblurratio*(healthpulselengthmax-healthpulselengthmin);	// min and max heartbeat pulse lengths

		if(health_cur_old <= 0)
		if(!pp_skipinitialblur)
		{
			pp_healthblur = healthblur;
			pb_healthblurpulsetime = healthblurpulsetime;
		}
		
		pp_skipinitialblur = false;
		
		if(healthblur != pp_healthblur_target)
		{
			pp_healthblur_target = healthblur;
			pp_healthblur_rate = pp_healthblur_target - pp_healthblur;
			if(pp_healthblur_rate > 0)
				pp_healthblur_rate = pp_healthblur_rate/healthblurincreasetime;
			else
			if(pp_healthblur_rate < 0)
				pp_healthblur_rate = -healthblurmax/healthblurdecreasetime;
		}
		
		pp_healthblur += pp_healthblur_rate*frametime;
		
		if((pp_healthblur_rate > 0 && pp_healthblur >= pp_healthblur_target) || (pp_healthblur_rate < 0 && pp_healthblur <= pp_healthblur_target))
		{
			pp_healthblur_rate = 0;
			pp_healthblur = pp_healthblur_target;
		}

		if(healthblurpulsetime != pb_healthblurpulsetime_target)
		{
			pb_healthblurpulsetime_target = healthblurpulsetime;
			pb_healthblurpulsetime_rate = pb_healthblurpulsetime_target - pb_healthblurpulsetime;
			if(pb_healthblurpulsetime_rate < 0)
				pb_healthblurpulsetime_rate = pb_healthblurpulsetime_rate/healthblurincreasetime;
			else
			if(pb_healthblurpulsetime_rate > 0)
				pb_healthblurpulsetime_rate = (healthpulselengthmax-healthpulselengthmin)/healthblurdecreasetime;
		}
		
		pb_healthblurpulsetime += pb_healthblurpulsetime_rate*frametime;

		if((pb_healthblurpulsetime_rate > 0 && pb_healthblurpulsetime >= pb_healthblurpulsetime_target) || (pb_healthblurpulsetime_rate < 0 && pb_healthblurpulsetime <= pb_healthblurpulsetime_target))
		{
			pb_healthblurpulsetime_rate = 0;
			pb_healthblurpulsetime = pb_healthblurpulsetime_target;
		}	
		
		healthblurprogress_speed = 1/pb_healthblurpulsetime;
		pp_healthblurprogress += healthblurprogress_speed*frametime;

		if(pp_healthblurprogress > 1)
			pp_healthblurprogress-=1;
		
		if(pp_healthblurprogress <= beat1timeratio*0.5)
		{
			beatnum = 1;
			healthblurratio = pp_healthblurprogress/(beat1timeratio*0.5);
		}
		else
		if(pp_healthblurprogress <= beat1timeratio)
			healthblurratio = 1-((pp_healthblurprogress-beat1timeratio*0.5)/(beat1timeratio*0.5));
		else
		if(pp_healthblurprogress <= beat1timeratio+(beat2timeratio-beat1timeratio)*0.5)
		{
			beatnum = 2;
			healthblurratio = (pp_healthblurprogress-beat1timeratio)/((beat2timeratio-beat1timeratio)*0.5);
		}
		else
		if(pp_healthblurprogress <= beat2timeratio)
			healthblurratio = 1-((pp_healthblurprogress-(beat1timeratio+(beat2timeratio-beat1timeratio)*0.5))/((beat2timeratio-beat1timeratio)*0.5));
		else
			healthblurratio = 0;
			
		if(beatnum)
		if(beatnum != pp_beatnum_last)
		{
			if(pb_healthblurpulsetime > healthpulselengthmax*0.666)
			{
				if(beatnum == 1)
					soundname = player_heartbeat_slow1_sound;
				else
					soundname = player_heartbeat_slow2_sound;
			}
			else
			{
				if(beatnum == 1)
					soundname = player_heartbeat_fast1_sound;
				else
					soundname = player_heartbeat_fast2_sound;
			}
			
			pointsound(player_ent.origin+'0 0 56', soundname, min(1, pp_healthblur*0.3), ATTN_NORM);
		}
		
		pp_beatnum_last	= beatnum;	
		healthblur = pp_healthblur*healthblurratio;
	// LOW HEALTH BLUR END
	}
	
	totalblur = healthblur+blurintensity;
	if(totalblur != pp_totalblur)
	{
		pp_totalblur = totalblur;
		s = strcat(ftos(totalblur), " 1 0 0");
		cvar_set("r_glsl_postprocess_uservec1", s);
	}
}

void PostProcess_DeathSobel() =
{
	local vector vec;
	local string s;
	
	if(!death_time || time > death_time+3)
	if(!(pp_deathsobel != '0 0 0'))// && !death_time))
		return;
		
	if(death_time)	
	{
		if(health_cur <= 0)
			vec = '-1 1.5 0'*(min(1, (time-death_time)/3));
		else
			vec = '-1 1.5 0'*(1-min(1, (time-death_time)/10));
	}
	else
		vec = '0 0 0';
		
	if(vec != pp_deathsobel)
	{
		pp_deathsobel = vec;
		s = strcat(ftos(pp_deathsobel_x), " ", ftos(pp_deathsobel_y), " 0 0");
		cvar_set("r_glsl_postprocess_uservec2", s);
	}
}

void DeathRedScreen() =
{
	local float alph;
	
	if(death_time)
	if(!(health_cur > 0 && time > death_time+5))
	{
		if(health_cur <= 0)
			alph = (min(1, (time-death_time)/3));
		else
			alph = 1-(min(1, (time-death_time)/5));

		drawfill('0 0 0', vid_size, '1 0 0'+'0 1 1'*(1-alph), 1, DRAWFLAG_MODULATE);
	}
}

void PostProcesss_Reset() =
{
	PostProcess_Blur_ClearValues();
	cvar_set("r_glsl_postprocess_uservec1", "0 0 0 0");
	pp_deathsobel = '0 0 0';
	cvar_set("r_glsl_postprocess_uservec2", "0 0 0 0");	
}

void PostProcess() =
{
	if(player_ent)
	if(player_ent.inworld)
	{
		PostProcess_Blur();
		PostProcess_DeathSobel();
	}
}

entity	vwepent;
vector	view_bob;
float	bobdir;
vector	view_bob_sideang;
float	bobsidedir;
//float	oldplayervel;
float	pmove_onground;
float	stopbob;
float	stopbobang;
float	playerjumping;
void UpdateViewBob() =
{
	local float vellen, velratio, totalbobdist, bobspeed, viewbobspeed, maxbob, minbob, maxbobdistleft, totalbobangdist, maxbobang, minbobang, bobangspeed, orgrunspeedmultiplier, angrunspeedmultiplier;

	if(!player_ent)
		return;
	
	if(!frametime)
		return;
	
	vellen = vlen(pmove_vel);

	orgrunspeedmultiplier = cvar("bob_runspeedmultiplier_offset");
	angrunspeedmultiplier = cvar("bob_runspeedmultiplier_angles");
	
	totalbobdist = min(vellen, 240)*0.01 + max(0, (vellen-240))*0.01*orgrunspeedmultiplier;
	totalbobangdist = min(vellen, 240)*0.0025 + max(0, (vellen-240))*0.0025*angrunspeedmultiplier;	
	
	if(vellen)
		velratio = 240/vellen;

	bobspeed = (0.45 + 0.45*(velratio-1)*0.5)*0.5;
	bobangspeed = bobspeed*2;//totalbobangdist/(bobspeed*2);
//	bobspeed = totalbobdist/bobspeed;
	maxbob = totalbobdist*0.5;
	minbob = totalbobdist*-0.5;
	maxbobang = totalbobangdist*0.5;
	minbobang = totalbobangdist*-0.5;

	if(pmove_onground)
		playerjumping = false;
	else
	if(!playerjumping)
	{
		playerjumping = true;
		if(bobdir == 0 && view_bob_z > 0)
			bobdir = 1;
		else
		if(bobdir == 1 && view_bob_z < 0)
			bobdir = 0;
			
		if(bobsidedir == 0 && view_bob_sideang_z > 0)
			bobsidedir = 1;
		else
		if(bobsidedir == 1 && view_bob_sideang_z < 0)
			bobsidedir = 0;			
	}
	
	if(bobdir == 0)
	{
		bobspeed = totalbobdist/(bobspeed*1.4);
		bobangspeed = totalbobangdist/(bobangspeed*0.8);
		maxbobdistleft = maxbob*pmove_onground - view_bob_z;
	}
	else
	{
		bobspeed = totalbobdist/(bobspeed*0.6);
		bobangspeed = totalbobangdist/(bobangspeed*1.2);
		maxbobdistleft = view_bob_z - minbob*pmove_onground;
	}
	
	if(!bobspeed)
		return;
		
	maxbobdistleft = min(1, maxbobdistleft/(bobspeed*frametime));
	viewbobspeed = bobspeed*maxbobdistleft*frametime;
	view_bob_z = view_bob_z + viewbobspeed*(1-bobdir*2);
		
	if(bobsidedir == 0)
	{
	//	bobangspeed = totalbobdist/(bobangspeed*1.4);
		maxbobdistleft = maxbobang*pmove_onground - view_bob_sideang_z;
	}
	else
	{
	//	bobangspeed = totalbobdist/(bobangspeed*0.6);
		maxbobdistleft = view_bob_sideang_z - minbobang*pmove_onground;
	}		

	maxbobdistleft = min(1, maxbobdistleft/(bobangspeed*frametime));
	viewbobspeed = bobangspeed*maxbobdistleft*frametime;//	print(ftos(viewbobspeed));print("\n");	
	view_bob_sideang_z = view_bob_sideang_z + viewbobspeed*(1-bobsidedir*2);//*0.5;
	
	if(view_bob_z <= minbob || view_bob_z >= maxbob)
	if(bobdir)
	{
		bobdir = 0;
		if(bobsidedir)
			bobsidedir = 0;
		else
			bobsidedir = 1;
	}
	else
		bobdir = 1;
}

void DrawReticle(float RETFL) =
{
	local string imgname;
	local vector img_size, pos;

	img_size = '18 19 0';
	pos = vid_size*0.5-img_size*0.5;
	
	switch(RETFL)
	{
		case RETFL_USE:		imgname = "gfx/use.tga";		img_size = '32 32 0';	break;
		case RETFL_GRAB:	imgname = "gfx/grab.tga";			img_size = '32 32 0';	break;
	}
	
	drawpic(pos, imgname, img_size, '0 1 0.2', 1, 0);
}

void	Predraw_SkyEnt() =
{
	if(player_ent != world)
		setorigin(self, player_ent.origin);
}

void UpdateSky() =
{
	if(drawingsurfacetile && !sky_ent)
	{
		sky_ent = spawn();
		setmodel(sky_ent, sky_model);
		sky_ent.scale = 5;
		sky_ent.predraw = Predraw_SkyEnt;
		sky_ent.drawmask = MASK_NORMAL;
		
	//	localcmd("fog 0.8 0 0 0 1 1300 16384 -1\n");
	}
	else
	if(!drawingsurfacetile && sky_ent != world)
	{
		Remove(sky_ent);
		sky_ent = world;
		
	//	localcmd("fog 0.8 0 0 0 1 1300\n");
	}
	
	drawingsurfacetile = false;
}

void UpdateFog() =
{
	if(visibletiles_inside_fog == drawfog)
		return;
		
	drawfog = visibletiles_inside_fog;	
		
	if(drawfog == FOG_DUNGEON_ENTRANCE_CLOSE)
		localcmd("fog 0.8 0 0 0 1 1300 16384 -1\n");	
//		localcmd("fog 0.2 0 0 0 1 2400 26384 800 128\n");
	else
	if(drawfog == FOG_DUNGEON_ENTRANCE_FAR)
		localcmd("fog 0.8 0 0 0 1 1300 16384 250\n");
	else
//	if(insidesurfacetile)
	if(drawfog == FOG_SURFACE)
		localcmd("fog 0.8 0 0 0 1 1300 16384 -1\n");
//		localcmd("fog 0.2 0 0 0 1 2400 26384 800 128\n");
	else
		localcmd("fog 0.8 0 0 0 1 1300\n");
}

void CvarUpdate() =
{
	ambient_radius = cvar("ambient_radius");
	ambient_color = stov(cvar_string("ambient_color"));
	chase_active = cvar("chase_active");
}

// CSQC_UpdateView - Called every rendered frame on the client.  Useful for HUD drawing operations.
void CSQC_UpdateView(float cwidth, float cheight)
{
	local vector view_ang, view_org, ang, chase_ofs, ofs, vieworg_bob, viewang_bob, vweporg_bob, vwepang_bob;

	GetClientStats();
	Video_Update();	
	BindMap_Update();
	CvarUpdate();
	UpdateTileVisibility();
	R_UpdateVelocityChain();
	
	UpdateSky();
	UpdateFog();
	
	hide_minimap = cvar("cl_hideminimap");
	
	// ALWAYS Clear Current Scene First
	clearscene();

	// Assign Standard Viewflags
		// Draw the World (and sky)
		setproperty(VF_DRAWWORLD, 1);
		// Draw the Crosshair
		if(!hide_reticle)
		if(!reticleflags)
			setproperty(VF_DRAWCROSSHAIR, 1);
		// Draw the Engine Status Bar (the default Quake HUD)
		setproperty(VF_DRAWENGINESBAR, 0);

	ShakeView();
	
	if(chase_active)
	{
		makevectors(input_angles);
		chase_ofs = v_forward*-1*cvar("chase_back");
		chase_ofs += v_up*cvar("chase_up");
	}
	
	view_org = pmove_org+player_ent.origin+'0 0 22'+chase_ofs+view_shake_ofs;
	view_ang = input_angles;	
//	view_ang = TiltView(view_ang);
	
	if(!chase_active)
	{
		view_ang = StrafeTiltView(view_ang);	
		UpdateViewBob();

		makevectors(view_ang);	
		
		ofs = stov(cvar_string("bob_intensity_vweporg"));
		ofs_x = ofs_x*view_bob_sideang_z;
		ofs_y = ofs_y*view_bob_sideang_z;
		ofs_z = ofs_z*view_bob_z;
		vweporg_bob += v_forward*ofs_x;
		vweporg_bob += v_right*ofs_y;
		vweporg_bob_z = ofs_z;
		vwepang_bob = stov(cvar_string("bob_intensity_vwepang"));
		vwepang_bob_x = vwepang_bob_x*view_bob_sideang_z;
		vwepang_bob_y = vwepang_bob_y*view_bob_sideang_z;
		vwepang_bob_z = vwepang_bob_z*view_bob_sideang_z;
		
		UpdateVWep(view_org+vweporg_bob, view_ang+vwepang_bob);
	}
	
	// Setup Entities to be Rendered (include all base types; normal, engine and viewmodels)
	addentities(MASK_NORMAL | MASK_ENGINE | MASK_ENGINEVIEWMODELS);
	
	R_AddEffects();

	if(!chase_active)
	{
		ofs = stov(cvar_string("bob_intensity_vieworg"));
		ofs_x = ofs_x*view_bob_z;
		ofs_y = ofs_y*view_bob_sideang_z;
		ofs_z = ofs_z*view_bob_z;
		vieworg_bob += v_forward*ofs_x;	
		vieworg_bob += v_right*ofs_y;
		vieworg_bob_z = ofs_z;
	}
	
	player_vieworg = view_org+vieworg_bob;
	setproperty(VF_ORIGIN, player_vieworg);

	
	local vector player_ang;
	if(player_ent)
		player_ang_z = player_ent.angles_z;
	
	viewang_bob = stov(cvar_string("bob_intensity_viewang"));
	viewang_bob_x = viewang_bob_x*view_bob_z;
	viewang_bob_y = viewang_bob_y*view_bob_sideang_z;
	viewang_bob_z = viewang_bob_z*view_bob_sideang_z;
	setproperty(VF_ANGLES, view_ang+player_ang+view_punchangle+viewang_bob);
	
	PostProcess();
	// Render the Scene
	renderscene();
	
	if(!hide_reticle)
	if(reticleflags)
		DrawReticle(reticleflags);
	
	DrawNameTags();
	
	DeathRedScreen();		
	
	if(player_ent)
	if(player_ent.inworld)
	{
		UpdateMiniMapForChunkLoc();
		DrawMiniMap();
		DrawHUD();
		HUDControls();
	}	
	
	DrawMenus();
	DrawCenterPrintMessages();
	
	DrawMouse();
	
	ClearInput();
	
	health_cur_old = health_cur;
	drawinfoforobj = world;
	drawinfo_stack = 0;
	getqbstacks = false;
	
//	drawingsurfacetile = false;
//	oldplayervel = vlen(player_ent.velocity);
		
//	if(input_buttons & BUTTON_3)
//	if(input_buttons_button_3_time < time)
//	{
//		input_buttons_button_3_time = time+0.2;
//		DropBomb(input_angles, pmove_org+'0 0 22');
//	}

//	makevectors(input_angles);
//	traceline(pmove_org, pmove_org+v_forward*1000, FALSE, world);
//	te_spark(trace_endpos, v_forward*-1, 100);
}