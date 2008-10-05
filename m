Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KmPJO-0002H7-U2
	for mharc-grub-devel@gnu.org; Sun, 05 Oct 2008 04:49:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KmPJM-0002GR-K0
	for grub-devel@gnu.org; Sun, 05 Oct 2008 04:49:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KmPJL-0002G6-Os
	for grub-devel@gnu.org; Sun, 05 Oct 2008 04:49:56 -0400
Received: from [199.232.76.173] (port=53740 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KmPJL-0002G3-KZ
	for grub-devel@gnu.org; Sun, 05 Oct 2008 04:49:55 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:34169 helo=kirsi2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KmPJK-0006zL-VM
	for grub-devel@gnu.org; Sun, 05 Oct 2008 04:49:55 -0400
Received: from [127.0.0.1] (84.248.105.254) by kirsi2.inet.fi (8.5.014)
	id 48DA300B0091009F for grub-devel@gnu.org;
	Sun, 5 Oct 2008 11:49:49 +0300
Message-ID: <48E87FB9.8070603@nic.fi>
Date: Sun, 05 Oct 2008 11:50:01 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.17 (Windows/20080914)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080901092753.3918cf73@gamma.lan>
	<20081004214640.5ab21f53@gibibit.com>
In-Reply-To: <20081004214640.5ab21f53@gibibit.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: Quoted-Printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] GSoC #10 new font engine (vs r1885)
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
X-List-Received-Date: Sun, 05 Oct 2008 08:49:56 -0000

Colin D Bennett wrote:
> Clean patch against SVN revision 1885.
>=20
> Regards,
> Colin

Thanks for the re-base.

Here are some comments about the patch.

Check the commenting of multi line comments.

> +int
> +grub_font_get_string_width (grub_font_t font, const char *str)
> +{
> +  int i;
> +  int width;
> +  struct grub_font_glyph *glyph;
> +  grub_size_t len;
> +
> +  len =3D grub_strlen (str);
> +
> +  for (i =3D 0, width =3D 0; i < len; i++)
> +    {
> +      glyph =3D grub_font_get_glyph (font, str[i]);
> +      width +=3D glyph->device_width;
> +    }
> +
> +  return width;
> +}

I do not see this being utf-8 compatible eg. it breaks our Unicode
displaying support. See how grub_putchar() handles this.

There is also the same problem in grub_video_vbe_draw_string().

> =3D=3D=3D modified file 'conf/sparc64-ieee1275.rmk'
> --- conf/sparc64-ieee1275.rmk	2008-09-08 12:52:30 +0000
> +++ conf/sparc64-ieee1275.rmk	2008-10-05 04:30:04 +0000

As font code is common code. There is no need to modify sparc64 specific
makefile. You have correctly modified common.rmk so that is enough. If
sparc64 support should be moved to use common.rmk like any other arch.
Let it rot.

> =3D=3D=3D added file 'font/loader.c'
> --- font/loader.c	1970-01-01 00:00:00 +0000
> +++ font/loader.c	2008-10-05 04:30:04 +0000

> +/*
> +   Read a 16-bit big-endian integer from FILE, convert it to native by=
te
> +   order, and store it in *VALUE.
> +   Returns 0 on success, 1 on failure.
> + */
> +static int
> +read_be_uint16 (grub_file_t file, grub_uint16_t * value)

Are you fan of bigendian or why did you choose that :) ?

> +struct grub_font_glyph *
> +grub_font_get_glyph (grub_font_t font, grub_uint32_t code)

I would propose to but all public API's to one file.

> =3D=3D=3D modified file 'include/grub/video.h'
> --- include/grub/video.h	2008-10-05 04:28:39 +0000
> +++ include/grub/video.h	2008-10-05 04:30:04 +0000

Now that you have moved glyph rendering out from specialized glyph
rendering to bitmap rendering I would propose that no font rendering
code resides in Video API. I think this is a good move.

I would move that to font.mod (or perhaps to graphical terminal?). We
can adapt other graphical terminals to use video API to render stuff. It
just takes a bit time. But I think this time is as good as any to start
that process.

Lets have another look at it after those modifications :)

Thanks,
Vesa J=E4=E4skel=E4inen



