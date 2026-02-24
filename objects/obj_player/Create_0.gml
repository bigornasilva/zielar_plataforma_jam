velv = 0
velh = 0
maxvelh= 2.5
maxvelv = 6
grav = .3

estado = noone
dir = 1

right = noone
left = noone
up = noone
down = noone
tiro = noone

chao = noone

inputs = function()
{
    right = keyboard_check(vk_right) or keyboard_check(ord("D"))
    left = keyboard_check(vk_left) or keyboard_check(ord("A"))
    up = keyboard_check(ord("W")) 
    down = keyboard_check(vk_down) or keyboard_check(ord("S"))
    tiro = mouse_check_button(mb_left) or keyboard_check(ord("E"))
} 

no_chao = function()
{
    chao = place_meeting(x,y+1,obj_block)
} 

movimento = function()
{
    inputs()
    no_chao()
    velh = (right - left) * maxvelh
    velv = clamp(velv, -maxvelv,maxvelv)
    move_and_collide(0,velv,obj_block,12)
    move_and_collide(velh,0,obj_block)
     image_xscale = dir
    
    if !chao
    {
        velv+=grav
    }
    else {
    	if up
        {
            velv-=maxvelv
        }
    }
    
   if velh !=0
    {
        dir = sign(velh)
    }
    if tiro
    {
        estado=estado_magia
    }
} 


estado_idle = function()
{
    inputs()
   if velh == 0 
    {
        sprite_index = spr_idle_player
    }
    else {
    	estado = estado_walk
      
    }
    if up and chao
    {
        estado=estado_jump
    }
 
} 

estado_walk = function()
{
   if velh !=0 
    {
        sprite_index = spr_player
    }
    else {
    	if velh == 0 estado = estado_idle
    }
       if velv <0 estado=estado_jump   
} 

estado_jump = function ()
{
        
    if velv<0
    {
       sprite_index = spr_jump
    }
    if velv>0
    {
        sprite_index = spr_caindo
    }
    if chao
    {
        estado=estado_idle
    }
}

estado_magia = function ()
{
    sprite_index = spr_magia
    
    if sprite_index>=1
    {
        var magia = instance_create_depth(x,y,depth-1,obj_magia)
        magia.speed = 5*dir
        magia.y = y-16
        magia.x = x + (dir * 12)
    }
    
    if sprite_index >= image_number-1
    {
        estado=estado_idle
    }
}

estado = estado_idle