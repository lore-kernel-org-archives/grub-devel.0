Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ElD00-0004My-Pf
	for mharc-grub-devel@gnu.org; Sat, 10 Dec 2005 17:15:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ElCzy-0004Lv-4c
	for grub-devel@gnu.org; Sat, 10 Dec 2005 17:15:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ElCzx-0004L6-80
	for grub-devel@gnu.org; Sat, 10 Dec 2005 17:15:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ElCzw-0004Kz-3X
	for grub-devel@gnu.org; Sat, 10 Dec 2005 17:15:20 -0500
Received: from [157.24.2.30] (helo=smtp1.cc.lut.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ElD1N-0005GA-1w
	for grub-devel@gnu.org; Sat, 10 Dec 2005 17:16:49 -0500
Received: from localhost (smtp1 [127.0.0.1])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 0F8C7701E9
	for <grub-devel@gnu.org>; Sun, 11 Dec 2005 00:14:51 +0200 (EET)
Received: from smtp1.cc.lut.fi ([127.0.0.1])
	by localhost (smtp1.cc.lut.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 01499-07 for <grub-devel@gnu.org>;
	Sun, 11 Dec 2005 00:14:50 +0200 (EET)
Received: from [192.168.1.100] (lk4-a-4-1.lnet.lut.fi [157.24.102.107])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id AF263701AE
	for <grub-devel@gnu.org>; Sun, 11 Dec 2005 00:14:49 +0200 (EET)
Message-ID: <439B535F.3060702@nic.fi>
Date: Sun, 11 Dec 2005 00:14:55 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 1.4.1 (Windows/20051006)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <435B72E9.6070603@nic.fi>
	<200511181206.49374.okuji@enbug.org>	<43836C33.5090508@nic.fi>
	<200511252125.29459.okuji@enbug.org>	<4387AC45.20208@nic.fi>
	<20051126153624.3b4f486f@synapse>	<43891089.1050403@nic.fi>
	<87ek4lq4ak.fsf@xs4all.nl>	<439B3F1A.5070204@nic.fi>
	<873bl0mz5t.fsf@xs4all.nl>
In-Reply-To: <873bl0mz5t.fsf@xs4all.nl>
X-Enigmail-Version: 0.93.0.0
Content-Type: text/plain; charset=ISO-8859-1
X-Virus-Scanned: by lut.fi
Content-Transfer-Encoding: quoted-printable
Subject: Re: Video subsystem draft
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
X-List-Received-Date: Sat, 10 Dec 2005 22:15:23 -0000

Marco Gerards wrote:
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>=20
>>> I don't like using grub_uint*_t for parameters.  Just use normal
>>> integers instead.  These types just have to be used for ABIs and
>>> network and disk access.  In the case of APIs such types should be
>>> avoided.
>>>
>>> So better use "int height" instead of "grub_uint32_t height".  This i=
s
>>> especially important for portability and it serves no purpose.
>> Ok... grub_uint32_t is unsigned version, so would it be reasonable to
>> use unsigned int instead of int and do we assume that int is normally
>> signed, or should I explicitly write signed int or unsigned int?
>=20
> I would just used `int' and `unsigned int'.  It's just important that
> you don't explicitly use a specific amount of bits and leave that to
> the compiler.

Ok. Can I assume that unsigned int always has at least 32 bits? Or do I
need to specify some types needing 32 bits using grub_uint32_t ? I will
use grub_uint32_t and friends in VBE structures, but in video subsystem
it is irrelevant.

>>> Is it possible to pass parameters like depth to grub_video_setup?
>> Depth?... Are you thinking 3D-displays here :) ? Or are you building u=
p
>> some kind of Z-buffering?
>=20
> Depth means the amount colors.  For example you can have a 16 bits
> depth, which means 65536 colors per pixel.

Okey, bits per pixel then, or color depth :)... Currently it is auto
detecting best possible bits per pixel mode. We could allow mode_type
parameter to assist on selection of the best matching mode. And if there
is no exact match, one bit in mode_type could tell what to do in that
situation. Should best matching mode be selected, or only exact matches
allowed. If there is no valid mode in display driver it will fall back
to next listed driver and try to initialize mode with same parameters.

I thinked that selecting the bpp is not important and I optimized it out
 :), but if this is wanted feature I think guiding is better option.
There are many different RGB modes and I think that it would be most
reasonable to ask generally a RGB mode and then select best one.

>>> How would scrolling work if a background picture was used?
>> I was planning that terminal would implement background picture
>> handling. And if there is a background picture that would scroll when
>> the screen is about to scroll. That area must be redrawn. Fanciest
>> option here would be that there would be graphical layers, but that is
>> more a "window manager issue" than a video driver issue.
>=20
> If you use double buffering, you can use a few buffers:
>=20
> 1) the background
> 2) the text and whatever the console needs for output
> 3) some buffer to which #1 is copied and #2 is copied (using 0 as
>    transparancy or so)
> 4) The visible buffer
>=20
> In that case you draw to buffer 2, prepare buffer 3.  When you want to
> show buffer 3 you switch it with buffer 4.
>=20
> What do you think of that?

That's not exactly double buffering :). It's more like a layering
combined with double buffering.

But your idea of layers with data can be used and is most likely good
approach. But should this be implemented in video driver or elsewhere. I
have tried to make video drivers simple to implement. Rest of the
graphics system would then implement fancier functions.

In here I would see this as a job of "window manager". In grub's case
this is more like a responsibility of the terminal :).

There are two approaches that I see here:

1) Terminal's responsibility

Rendering sequence would be:

- Zero out back buffer (optional)
- Terminal would draw background bitmap
- Terminal could use multiple additional bitmaps layers and upper layers
could include transparency information
- Terminal must use font manager in order to draw text, unless glyph
drawing is implemented elsewhere.
- Swap front/back buffers

Now good thing here is that video driver is not bloated. Bad thing here
is that handling of those bitmaps would most likely need same
functionality as is provided in non-bitmap video driver.

2) Partially video drivers responsibility

Add support for rendering targets. Caller could create virtual screens
that can be used to render with normal drawing functions. This would
shift some of the jobs to video subsystem.

Rendering sequence could be something like:

- Zero out back buffer (optional)
- Render background from render target 0 (or from bitmap)
- Render additional layers from other render targets (or from bitmaps)
- Render text layer using font manager or another render target
- Swap front/back buffers

In order to use render targets, they must be created and they should be
based on the actual screen properties. Eg. Same color order and so on.
Resolution of the render targets could be different. This is to fasten
blitting process. There is also possibility to "lock" render target in
order to do pixel buffer modifications.

To map text layer to render target ideology, there would be need to
create correct size render target. Then use display driver provided
glyph rendering code to display actual text. Scrolling is really easy in
this case. But when drawing to render target we must remember to specify
all transparent areas.

Con's of the render targets is that eats quite lot of more memory than
then first idea. But with them we can get prettier output more easily.

This render target could be a viable solution, even though it shifts
some more work to video subsystem. It's not too hard to implement render
target support. So if this is a route we take it's Ok for me.

But now comes the important question :)... How advanced we want this
video subsystem to be in GRUB ?



