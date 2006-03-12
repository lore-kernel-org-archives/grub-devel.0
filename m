Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FIY1w-000854-Gz
	for mharc-grub-devel@gnu.org; Sun, 12 Mar 2006 16:23:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FIY1v-000813-1r
	for grub-devel@gnu.org; Sun, 12 Mar 2006 16:23:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FIY1r-0007qu-O1
	for grub-devel@gnu.org; Sun, 12 Mar 2006 16:23:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FIY1r-0007qf-JI
	for grub-devel@gnu.org; Sun, 12 Mar 2006 16:23:07 -0500
Received: from [157.24.2.30] (helo=smtp1.cc.lut.fi)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FIY5g-000237-6s
	for grub-devel@gnu.org; Sun, 12 Mar 2006 16:27:04 -0500
Received: from localhost (smtp1 [127.0.0.1])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 21A87703A2;
	Sun, 12 Mar 2006 23:23:04 +0200 (EET)
Received: from smtp1.cc.lut.fi ([127.0.0.1])
	by localhost (smtp1.cc.lut.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 11871-05; Sun, 12 Mar 2006 23:23:03 +0200 (EET)
Received: from [192.168.1.100] (lk4-a-4-1.lnet.lut.fi [157.24.102.107])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id B7F697039D;
	Sun, 12 Mar 2006 23:23:03 +0200 (EET)
Message-ID: <44149144.80109@nic.fi>
Date: Sun, 12 Mar 2006 23:23:16 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 1.5 (Windows/20051201)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4407474E.6060708@nic.fi>
	<87y7zrg34j.fsf@xs4all.nl>	<44085F78.8020409@nic.fi>
	<87y7zfiuqa.fsf@xs4all.nl>
In-Reply-To: <87y7zfiuqa.fsf@xs4all.nl>
X-Enigmail-Version: 0.93.2.0
Content-Type: text/plain; charset=ISO-8859-1
X-Virus-Scanned: by lut.fi
Content-Transfer-Encoding: quoted-printable
Cc: 
Subject: Re: New patch for video subsystem...
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 12 Mar 2006 21:23:11 -0000

Marco Gerards wrote:
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>=20
> Hi Vesa,
>=20
> Thanks a lot for the amount of work you did again!  Sorry I am this
> late with reviewing the patch.  I assume if someone else wanted to
> comment on your code, he would've done so by now.  Can you please
> correct the patch using my comments (and check if they also apply
> elsewhere in your code) and commit the patch after that?
>=20
> First of all some general comments.  Please look for these issues in
> the entire file, I didn't mark all:
>=20
> - Between two lines in a ChangeLog entry or comment, use two spaces
>   after the `.'.

Hope I catched all instances you were referring to. I think all comments
had those already.

> - Sometimes in function calls/prototypes you can join lines by using
>   multiple arguments on a line.  Please do this, but make sure the
>   line does not get too long (stay below 80).

Actually not all lines can be limited to 80 :|... But I will try to make
sure most of them fit nicely.

> - Sometimes you use too many braces for if statements.  Can you change
>   this so the code looks a bit more like the rest of GRUB?

I'll try to follow this as good as I can :)

I will send new patch a bit later as a new email as this email gets
quite large :).

Thanks,
Vesa J=E4=E4skel=E4inen

>> Marco Gerards wrote:
>>> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>> Well that default is in videoterm, and if it is not loaded then I do n=
ot
>> see that as a problem. We can change the default resolution easily if
>> that is the case. And if you need it for other purposes currently you
>> will need to tell what mode you want.
>>
>> Nowadays 1024x768 is a normal standard resolution.
>=20
> Right.  The problem is this:
>=20
> When using network boot, you can specify which modules you want to
> use.  If you do not have a grub.cfg, or can't load it for some reason,
> you will not get a working terminal if you only can do VGA.  I think
> we can assume everyone has VGA, so we can use 640x400x4bpp.  Of course
> it should be possible to select a higher resolution afterwards.

Default was changed to 640x480 as per Okuji's request. I think we should
adapt that VGA console as a VGA driver that supports those "general"
cases when requested. Other memory models (like 4 bit planar modes) can
be supported later on if there is a real need.

Only problem there is that VBE does not list those VGA modes at all. In
example my card only lists modes that are better than 8 bit indexed
modes. Adding support for requesting 4 bit modes actually means to add
more flags to video setup interface functionality and then hard coding
those modes as a list.

OR we could perhaps add support to request specific mode number. But
there is currently no way to give that specific information from console
to driver. If we assume that this number is not anything, then it could
be added as set of bits in flags.

>>> As for the name, I do not think videoterm is a good name.  For my
>>> feeling something like `fbterm' or so is better.  Perhaps someone els=
e
>>> has some good suggestions.
>> I am all ears for suggestions.
>=20
> What did you think of fbterm, as I proposed?  I think it is better,
> but I do not think it is perfect, so better suggestions are still
> welcome. :-)

I do not think that fbterm informs user that it is using to video
subsystem. I think that videoterm informs user that it needs video driver=
.

As discussed on IRC, I have now renamed it to gfxterm.

>>>> width=3D<value>
>>>> height=3D<value>
>>>> index
>>>> rgb
>>>> <width>x<height>x<depth>
>>>>
>>>> And you can make combo's of those like:
>>>>
>>>> set video_mode=3D"width=3D1024 height=3D768 rgb"
>>> I prefer to just use a simplified notation.  So 1024x768x24.  Most
>>> people understand this notation, it will make scripting easier and
>>> doesn't require that much code for parsing.
>> Reason why I added more complex one is that there might be settings th=
at
>> would be good to be parsed to flags field.
>=20
> Can you give an example?  In that case we can better have a
> video_flags variable or so, I think.

One example could be that you want double buffered mode or something odd
that I cannot think at the moment. But if this information is taken out
of video_mode definition then there must be a video_flags.

As discussed on IRC, I have now modified it to following:
<width>x<height>[x<bits>]

If bits are omitted, then it would auto detect mode with best number of
colors for that resolution.

An example:
"1024x768x32" would initialize mode with resolution 1024x768 and only
accept 32 bit mode. If not found it will fail.

"1024x768x8" would initialize index color mode.

"1024x768" would initialize mode with best number of colors. If there is
a 32 bit mode, it would be selected. But if there is only index color
mode it would be selected.

>>>> +	* video/i386/pc/vbe.c: Refactored to new video subsystem.
>>> Just leave away this line.  Usually this is done by using `All users
>>> changed.' when interfaces change or functions are renamed.
>> Hmm. But then there is no mentioning about changes done in this file a=
t
>> all?. (I have removed it from current diff.)
>=20
> Oh, if there are other changes, they should be mentioned of course.
> But in that case your comment was not sufficient anyways.

Ok, I will try to summarize it more precisely then.

>>>> -# For vga.mod.
>>>> -vga_mod_SOURCES =3D term/i386/pc/vga.c
>>>> -vga_mod_CFLAGS =3D $(COMMON_CFLAGS)
>>>> -vga_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
>>> Why do you remove this?
>> After modifying the fontmanager it would have needed to make some
>> changes to VGA code. And I am not familiar with VGA planes and such, s=
o
>> I left it out.
>=20
> So the VGA code is broken now?

That is correct. I think it would be more preferable to port that
terminal as video driver. But it could stay as impedendant terminal
driver too. I can try to learn how how VGA planes work if that is
required, but if someone else has knowledge how it works, it would
fasten this process a bit.

>>>> +typedef grub_uint32_t grub_color_t;
>>> I think grub_video_color_t is better.
>> It is a long one, but changed.
>=20
> If you use Emacs, you can use the M-/ key combination to complete
> words.  It helps a bit in such cases. ;-)

I will try to stay as far as I can from Emacs ;)... But let's drop this
religious subject here.

>>>> +  /* Leave borders for virtual screen.  */
>>>> +  width =3D mode_info.width - (2 * 10);
>>>> +  height =3D mode_info.height - (2 * 10);
>>> Can you explain this?  Isn't it better to use some font width
>>> multiple?
>> It was something from the "hat". Basic idea here is here to show that =
it
>> can be anything. In future this most likely changes to something
>> completely different as we want(?) to have more flexibility on configu=
re
>> things.
>=20
> Oh, I see.  In that case it would be better to use a macro so the
> border width can be easily changed.  And it will make the code a bit
> easier to read (code with a lot of magic numbers is hard to read).

Changed as a DEFINE.

>>> bpp is set to 32, while number of colors says 256, are you sure this
>>> is correct?  I prefer a bpp of 8 as default, for compatibility
>>> reasons.
>> number_of_colors tells how many indexed colors we have in mode. In RGB
>> rendering target we have always 256 emulated indexed colors.
>>
>> As there is a comment in file (now perhaps better written), currently
>> only RGB rendering targets are supported. This is not a huge problem a=
s
>> blit function can handle it even for indexed color modes.
>=20
> Ehm?  So it doesn't work, but it does?  Sorry, I do not understand
> you.

In order to support indexed color images or indexed color values in
rendering code. There must be a support to have a list of RGB values for
every 256 color indices. Now this functionality is called as emulated
palette (as it is after all emulated, eg. not supported by video mode in
use).

Currently when you are creating a custom rendering target (a layer of
bitmap data), it only support creating of 32 bit rendering targets. So
hard coding this value to 256 will work correctly in this case as we
would use emulated palette anyway. If we initialize hardware indexed
color mode, even then we are going to store palette information in
emulated palette so we can freely use that information when emulating
indexed color operations for render targets in RGB modes.

You can even draw RGB render target to index color video screen as it
will try to find best match for colors. (though it might be quite ugly
in some cases)

> ---------------------------------------------------------------------
>=20
> The new patch:
>=20
>=20
>> diff -ruN -x '*CVS*' grub2/ChangeLog grub2.new/ChangeLog
>> --- grub2/ChangeLog	2006-02-09 00:42:47.000000000 +0200
>> +++ grub2.new/ChangeLog	2006-03-03 16:51:42.214034272 +0200
>> @@ -1,3 +1,110 @@
>> +2006-02-25  Vesa Jaaskelainen  <chaac@nic.fi>
>> +
>> +	* DISTLIST: Added include/grub/video.h, term/videoterm.c,
>> +	video/video.c. Removed term/i386/pc/vesafb.c.
>=20
> Please use double spaces between sentences.  Both in changelog entries
> and in comments.

Ok.

>> diff -ruN -x '*CVS*' grub2/commands/videotest.c grub2.new/commands/vid=
eotest.c
>> --- grub2/commands/videotest.c	1970-01-01 02:00:00.000000000 +0200
>> +++ grub2.new/commands/videotest.c	2006-03-03 16:56:57.792059120 +0200
>> @@ -0,0 +1,133 @@
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2006  Free Software Foundation, Inc.
>> + *
>> + *  This program is free software; you can redistribute it and/or mod=
ify
>> + *  it under the terms of the GNU General Public License as published=
 by
>> + *  the Free Software Foundation; either version 2 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  This program is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with this program; if not, write to the Free Software
>> + *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
>> + */
>> +
>> +#include <grub/machine/memory.h>
>> +#include <grub/video.h>
>> +#include <grub/types.h>
>> +#include <grub/dl.h>
>> +#include <grub/misc.h>
>> +#include <grub/normal.h>
>> +#include <grub/arg.h>
>> +#include <grub/mm.h>
>> +#include <grub/font.h>
>> +#include <grub/term.h>
>> +
>> +static grub_err_t
>> +grub_cmd_videotest (struct grub_arg_list *state __attribute__ ((unuse=
d)),
>> +                    int argc __attribute__ ((unused)),
>> +                    char **args __attribute__ ((unused)))
>> +{
>> +  if (grub_video_setup (1024,=20
>> +                        768,
>> +                        GRUB_VIDEO_MODE_TYPE_INDEX_COLOR) !=3D GRUB_E=
RR_NONE)
>> +    {
>> +      return grub_errno;
>> +    }
>=20
> Can you remove the braces?

Ok.

>> +  grub_getkey ();
>> +
>> +  grub_video_color_t color;
>> +  unsigned int x, y, width, height;
>=20
> Please just use a single declaration per line.  So you would have to
> split this up into 4 lines.

Ok.

>> +  grub_video_set_viewport (x + 150, y + 150, width - 150*2, height - =
150*2);
>=20
> Spaces around the `*'.

Ok.

>> +  color =3D grub_video_map_rgb (77,33,77);
>=20
> Spaces after the `,'.

Ok.

>> +  color =3D grub_video_map_rgb (255,255,255);
>=20
> Likewise.

Ok.

>> +  grub_video_blit_glyph (&glyph, color, 16*2, 16);
>=20
> And here.

Ok.

>> +  for (i =3D 0; i < 16; i++)
>> +    {
>> +      grub_printf("color %d: %08x\n", i, palette[i]);
>> +    }
>=20
> Braces.

Ok.

>> +  glyph->height =3D 16;
>> +  glyph->baseline =3D (16*3)/4;
>=20
> Spaces.

Ok.

>> -	  if (grub_file_read (font->file, (char *) &w, 4) !=3D 4)
>> +	  if ((len =3D grub_file_read (font->file, (char *) &w, sizeof (w)))=
 !=3D 4)
>=20
> The last 4 should also be a sizeof.

Ok.

>> +          /* Temporary workaround, fix font bitmap.  */
>> +          for (y =3D 0; y < 16; y++)
>> +            {
>> +              for (x =3D 0; x < w; x++)
>> +                {
>> +                  glyph->bitmap[y * w + x] =3D bitmap[x * 16 + y];
>> +                }
>> +            }
>=20
> Braces.

Ok.

>> +struct grub_video_mode_info {
>=20
> Can you move the brace to the next line?

Ok.

>> +  /* Text buffer for virual screen. Contains (columns * rows) number
>> +     of entries.  */
>=20
> Typo.

Fixed.

>> +  /* Intialize user requested mode.  */
>=20
> Typo.

Fixed.

>=20
>> +  /* Create virtual screen.  */
>> +  if (grub_virtual_screen_setup (10,
>> +                                 10,
>> +                                 width,
>> +				 height) !=3D GRUB_ERR_NONE)
>=20
> This fits on less lines, I think?

Yes, changed 10's to DEFAULT_BORDER_SIZE.

>> +static void
>> +redraw_screen_rect (unsigned int x,=20
>> +                    unsigned int y,=20
>> +                    unsigned int width,=20
>> +                    unsigned int height)
>=20
> Doesn't this fit on two lines?

Ok.

>> +  grub_video_blit_render_target (text_layer,
>> +                                 x,
>> +                                 y,
>> +                                 x - virtual_screen.offset_x,
>> +                                 y - virtual_screen.offset_y,
>> +                                 width,
>> +                                 height);
>> +}
>=20
> Same here.

Ok. I made it as 4 lines.

>> +      if (x < dirty_region.top_left_x)
>> +        {
>> +          dirty_region.top_left_x =3D x;
>> +        }
>> +      if (y < dirty_region.top_left_y)
>> +        {
>> +          dirty_region.top_left_y =3D y;
>> +        }
>> +      if ((x + (int)width - 1) > dirty_region.bottom_right_x)
>> +        {
>> +          dirty_region.bottom_right_x =3D x + width - 1;
>> +        }
>> +      if ((y + (int)height - 1) > dirty_region.bottom_right_y)
>> +        {
>> +          dirty_region.bottom_right_y =3D y + height - 1;
>> +        }
>=20
> Please remove the braces.

Ok.

>> +static void
>> +grub_videoterm_gotoxy (grub_uint8_t x, grub_uint8_t y)
>> +{
>> +  if (x >=3D virtual_screen.columns || y >=3D virtual_screen.rows)
>> +    {
>> +      grub_error (GRUB_ERR_OUT_OF_RANGE, "invalid point (%u,%u)",
>> +		  (unsigned) x, (unsigned) y);
>> +      return;
>> +    }
>=20
>=20
> I wonder if it is useful to do error handing here.  First of all,
> callers should be more careful.  And I think the user does not want to
> be bothered with this.  I think it is better to set x and y to max and
> continue as if nothing happened.
>=20
> Or you might want to use grub_printf to show when something like this
> happens.  Or perhaps using assertions would be nice here, but we do
> not have assertions (yet).

Changed it to clamp to maximum size.

>> +/* General TODO's:
>> +   - Implement mode optimized operations and automatically select bes=
t
>> +
>> +*/
>=20
> Better move this to the wiki.

Already have some local implementation for this, so removed the line.
Will discuss this after the commit.

>> +      /* Get alpha component.  */
>> +      if (source->mode_info.reserved_mask_size > 0)
>> +        {
>> +          tmp =3D color >> source->mode_info.reserved_field_pos;
>> +          tmp &=3D (1 << source->mode_info.reserved_mask_size) - 1;
>> +          tmp <<=3D 8 - source->mode_info.reserved_mask_size;
>> +          tmp |=3D (1 << (8 - source->mode_info.reserved_mask_size)) =
- 1;
>> +        }
>>        else
>> -	{
>> -	  grub_vbe_set_pixel_rgb (x,
>> -                                  y,
>> -                                  0,
>> -                                  0,
>> -                                  0);
>> -	}
>=20
> Can this be done on a single line and without braces?

You probably though something else here ;). Anyway there were some extra
braces at this location that I removed.

>> +  /* Draw glyph.  */
>> +  for (j =3D 0; j < height; j++)
>> +    {
>> +      for (i =3D 0; i < width; i++)
>> +        {
>> +          if ((glyph->bitmap[((i + x_offset) / 8)=20
>> +                             + (j + y_offset) * (charwidth / 8)]=20
>> +               & (1 << ((charwidth - (i + x_offset) - 1) % 8))))
>> +            {
>> +              grub_video_vbe_draw_pixel (x+i, y+j, color);
>> +            }
>> +        }
>> +    }
>=20
> Braces..

Fixed.

>=20
>> +GRUB_MOD_INIT(video_i386_pc_vbe)
>> +{
>> +  grub_video_register (&grub_video_vbe_adapter);
>> +}
>> +
>> +GRUB_MOD_FINI(video_i386_pc_ovbe)
>=20
> Typo.

Fixed.

>> +grub_err_t
>> +grub_video_get_info (struct grub_video_mode_info *mode_info)
>> +{
>> +  if (! grub_video_adapter_active)
>> +    {
>> +      return grub_error (GRUB_ERR_BAD_DEVICE, "No video mode activate=
d");
>> +    }
>=20
> Can you remove the brace?  Same for all other functions with this same
> check.

Done.



