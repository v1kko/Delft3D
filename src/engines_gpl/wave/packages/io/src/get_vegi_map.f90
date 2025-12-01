!----- GPL ---------------------------------------------------------------------
!                                                                               
!  Copyright (C)  Stichting Deltares, 2011-2024.                                
!                                                                               
!  This program is free software: you can redistribute it and/or modify         
!  it under the terms of the GNU General Public License as published by         
!  the Free Software Foundation version 3.                                      
!                                                                               
!  This program is distributed in the hope that it will be useful,              
!  but WITHOUT ANY WARRANTY; without even the implied warranty of               
!  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the                
!  GNU General Public License for more details.                                 
!                                                                               
!  You should have received a copy of the GNU General Public License            
!  along with this program.  If not, see <http://www.gnu.org/licenses/>.        
!                                                                               
!  contact: delft3d.support@deltares.nl                                         
!  Stichting Deltares                                                           
!  P.O. Box 177                                                                 
!  2600 MH Delft, The Netherlands                                               
!                                                                               
!  All indications and logos of, and references to, "Delft3D" and "Deltares"    
!  are registered trademarks of Stichting Deltares, and remain the property of  
!  Stichting Deltares. All rights reserved.                                     
!                                                                               
!-------------------------------------------------------------------------------
!  
!  
subroutine get_vegi_map (sif, vegfil)
!
! Head routine for calling read_bot
!
use swan_flow_grid_maps
use Timers, only: timstrt, timstop
implicit none
type(input_fields)          :: sif
character(*)                :: vegfil
real                        :: fac =1.
integer                     :: timhandle = 0! Timer handle, initialized so it becomes a subroutine variable that keeps its value between subroutine calls

   call timstrt("get_vegi_map", timhandle)
   call read_bot (sif%veg     ,sif%mmax  ,sif%nmax  ,vegfil    ,fac )
   call timstop(timhandle)
end subroutine get_vegi_map
