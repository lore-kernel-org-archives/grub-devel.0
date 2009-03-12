Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhqGS-00085H-Jj
	for mharc-grub-devel@gnu.org; Thu, 12 Mar 2009 15:08:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhqGQ-00084x-K0
	for grub-devel@gnu.org; Thu, 12 Mar 2009 15:08:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhqGN-00084l-Vi
	for grub-devel@gnu.org; Thu, 12 Mar 2009 15:08:17 -0400
Received: from [199.232.76.173] (port=39301 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhqGN-00084i-Q4
	for grub-devel@gnu.org; Thu, 12 Mar 2009 15:08:15 -0400
Received: from gateway09.websitewelcome.com ([67.18.15.8]:47355)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1LhqGN-0005nD-Bi
	for grub-devel@gnu.org; Thu, 12 Mar 2009 15:08:15 -0400
Received: (qmail 25191 invoked from network); 12 Mar 2009 19:08:16 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway09.websitewelcome.com with SMTP; 12 Mar 2009 19:08:16 -0000
Received: from [67.185.177.95] (port=57598 helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1LhqGG-0006Rn-EZ; Thu, 12 Mar 2009 14:08:08 -0500
Date: Thu, 12 Mar 2009 12:08:08 -0700
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090312120808.0d099f9c@gibibit.com>
In-Reply-To: <498E9C26.40407@nic.fi>
References: <498E15D0.4090101@gmail.com>
	<498E9C26.40407@nic.fi>
X-Mailer: Claws Mail 3.7.1 (GTK+ 2.14.7; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/mH4G0XvgvSIMu1mGfgi1I6t";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [Bugfix] Characters disappearing in gfxterm [fix committed]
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
X-List-Received-Date: Thu, 12 Mar 2009 19:08:18 -0000

--Sig_/mH4G0XvgvSIMu1mGfgi1I6t
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, 08 Feb 2009 10:47:34 +0200
Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac@nic.fi> wrote:

> phcoder wrote:
> > Hello. I've run into the bug that when editing menu entry in gfxterm
> > characters disappear after cursor moves away from its position. Here is
> > bugfix
>=20
> I don't think this is a clean fix:
>=20
> > Index: term/gfxterm.c
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > --- term/gfxterm.c	(revision 1974)
> > +++ term/gfxterm.c	(working copy)
> > @@ -744,6 +744,8 @@
> >    /* Render cursor to text layer.  */
> >    grub_video_set_active_render_target (text_layer);
> >    grub_video_fill_rect (color, x, y, width, height);
> > +  if (! show)
> > +    write_char ();
> >    grub_video_set_active_render_target (GRUB_VIDEO_RENDER_TARGET_DISPLA=
Y);
> > =20
> >    /* Mark cursor to be redrawn.  */
>=20
> It is not designed to work in there. I think modifying this needs
> logical level approach and not ad hoc fix.

I developed a fix to this, which I committed (rev 2029) after testing
showed it to fix the problem and it didn't seem to cause any
regressions.

It makes sure that the character is redrawn properly, since drawing the
cursor destroys the character if already drawn there.

Vesa, I don't know if you think my fix is any cleaner or less ad hoc
than phcoder's solution since it works in a similar way.  I committed
it for now since it seems to me to be an improvement, at least, even if
there is a way for the code to better express its intention than
calling draw_cursor(0) or draw_cursor(1) to re-draw the
current character either with or without the cursor displayed.

There is still one other problem that remains with the cursor on the
menu entry editor, but it seems to be separate:  When the menu entry
editor is entered, (hit 'e' on a menu entry), the cursor initially does
not show up.  You have to move the cursor to make it show up.  However,
it does show up immediately when you enter the GRUB command line (hit
'c'), so I think it may have to do with the menu entry editor's way of
using the terminal--it will need more exploration.

Regards,
Colin

--Sig_/mH4G0XvgvSIMu1mGfgi1I6t
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.10 (GNU/Linux)

iEYEARECAAYFAkm5XZsACgkQokx8fzcGbYcljQCeLcuYMksv0jEVECHGTSiHKoKU
h+UAnjgSEo6wyAbSlkrMEtf4JoOzYgaN
=lET7
-----END PGP SIGNATURE-----

--Sig_/mH4G0XvgvSIMu1mGfgi1I6t--


