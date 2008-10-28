Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kuvbl-0007xK-MK
	for mharc-grub-devel@gnu.org; Tue, 28 Oct 2008 16:56:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kuvbj-0007w8-2I
	for grub-devel@gnu.org; Tue, 28 Oct 2008 16:56:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kuvbf-0007sg-BH
	for grub-devel@gnu.org; Tue, 28 Oct 2008 16:56:05 -0400
Received: from [199.232.76.173] (port=44444 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kuvbe-0007sF-OT
	for grub-devel@gnu.org; Tue, 28 Oct 2008 16:56:02 -0400
Received: from gateway13.websitewelcome.com ([67.18.137.85]:55462)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1Kuvbe-000777-AV
	for grub-devel@gnu.org; Tue, 28 Oct 2008 16:56:02 -0400
Received: (qmail 20984 invoked from network); 28 Oct 2008 21:06:40 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway13.websitewelcome.com with SMTP; 28 Oct 2008 21:06:40 -0000
Received: from [146.187.184.228] (port=36988 helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>)
	id 1KuvbW-0001C4-Au; Tue, 28 Oct 2008 15:55:54 -0500
Date: Tue, 28 Oct 2008 13:54:33 -0700
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081028135433.2927f595@gibibit.com>
In-Reply-To: <c56587950810281036k146a6229i9f92f9a02c305c55@mail.gmail.com>
References: <c56587950810281036k146a6229i9f92f9a02c305c55@mail.gmail.com>
X-Mailer: Claws Mail 3.6.1 (GTK+ 2.14.4; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/so+ZSRCQwAt_yS6e9JRa++J";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: mttza1@gmail.com
Subject: Re: Fancy menu theme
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
X-List-Received-Date: Tue, 28 Oct 2008 20:56:07 -0000

--Sig_/so+ZSRCQwAt_yS6e9JRa++J
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Tue, 28 Oct 2008 17:36:54 +0000
"Matt Sturgeon" <mttza1@gmail.com> wrote:

> Hi, I was looking at xfce themes and i notist that xfce has another
> feature, missing from GRUB 2:
>=20
> GRUB 2 uses the following system:
>=20
> [image: Box_slice_names.png]and[image: Box_slice_example_terminal.png]
>=20
> where as xfce uses this system:
>=20
> [image: Pixmaps of a xfwm4 window]
>=20
> they are exactly the same, except that xfce gives you the feature of a
> background for a title, and two edges for it.
> so if the fancy menu project by Collin Bennett could include a title
> option for the menu, and then incorporate a bg field for it, then
> GRUB 2 will be able to look similar to the OS of the theme creator
> (for example if they distributed GRUB with there OS) more easily.

Yes, there are several ways that the theme support can be made more
flexible.  Particularly, we could allow the themed boxes (which are
used for windows, selection highlights, etc.) to be composed of a set
of any number of pixmaps, where each pixmap has a placement and size
policy.  The current configuration looks like this:

- 4x corners : placed in the 4 corners of the box. Not scaled.
- 4x sides : placed along the top, bottom, left, and right of the box.
             Scaled to the correct length to fit the side based on the
             box's runtime size.
- center : pixmap scaled to fit the area not used by the sides/corners

A more flexible arrangement with arbitrary pixmap placement could allow
the addition of other pixmaps, such as

- title : title bar placed below the "north" side but above the
          "center". Centered. Not scaled.


The actual format used to specify the pixmap placement and size
policies would have to be decided, and a more advanced layout algorithm
would have to be implemented.  The one I have currently implemented is
obviously quite simple.


> it would also be good to include a close-window button on the terminal
> window, to make closing it easier.

Well, that would make sense if/when mouse support is added down the
road.  (It may not be too difficult, and I hope to tackle it some time.)

Regards,
Colin

--Sig_/so+ZSRCQwAt_yS6e9JRa++J
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkkHfA0ACgkQokx8fzcGbYeI4QCfRRRBNLYxjzklWoX93S+Pe3Og
L3IAn3Zrz5MJVSPOCHrHr27JirTHy32F
=sOyL
-----END PGP SIGNATURE-----

--Sig_/so+ZSRCQwAt_yS6e9JRa++J--


