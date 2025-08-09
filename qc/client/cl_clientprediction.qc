void ClientPrediction() =
{
	makevectors(input_angles_y * '0 1 0');
	wishvel = v_forward * self.movement_x + v_right * self.movement_y;
	
	if(self.movetype != MOVETYPE_WALK)
		wishvel_z = self.movement_z;
	else
		wishvel_z = 0;	
	
	wishdir = normalize(wishvel);
	wishspeed = vlen(wishvel);
	if (wishspeed > sv_maxspeed)
		wishspeed = sv_maxspeed;	

	if (self.movetype == MOVETYPE_NOCLIP) // noclip
	{
		self.flags = self.flags - (self.flags & FL_ONGROUND);
		self.velocity = wishdir * wishspeed;
	}		
	else	
	if (self.flags & FL_ONGROUND) // walking
	{		
		// friction
		if (self.velocity_x || self.velocity_y)
		{
			v = self.velocity;
			v_z = 0;
			f = vlen(v);		
			if (f < sv_stopspeed)
				f = 1 - frametime * (sv_stopspeed / f) * sv_friction;
			else
				f = 1 - frametime * sv_friction;		
				
			if (f < 0)
				self.velocity = '0 0 0';
			else
				self.velocity = self.velocity * f;		
				
			f = wishspeed - (self.velocity * wishdir);
			if (f > 0)
				self.velocity = self.velocity + wishdir * min(f, sv_accelerate * frametime * wishspeed);		
		}
	}
	else // airborn
	{
		if (wishspeed < 30)
			f = wishspeed - (self.velocity * wishdir);
		else
			f = 30 - (self.velocity * wishdir);
		if (f > 0)
			self.velocity = self.velocity + wishdir * (min(f, sv_accelerate) * wishspeed * frametime);
	}		