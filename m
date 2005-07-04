Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DpTq5-0005iV-6r
	for mharc-grub-devel@gnu.org; Mon, 04 Jul 2005 12:30:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DpTkh-0003H7-Q3
	for grub-devel@gnu.org; Mon, 04 Jul 2005 12:25:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DpTkT-000385-CH
	for grub-devel@gnu.org; Mon, 04 Jul 2005 12:24:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DpTkT-0002yM-3N
	for grub-devel@gnu.org; Mon, 04 Jul 2005 12:24:45 -0400
Received: from [64.233.184.203] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DpTp3-0003HB-F8
	for grub-devel@gnu.org; Mon, 04 Jul 2005 12:29:29 -0400
Received: by wproxy.gmail.com with SMTP id 71so791010wri
	for <grub-devel@gnu.org>; Mon, 04 Jul 2005 09:23:26 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:reply-to:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=m2lNVqFIWWUjNXudqVdwo/3TqedYx0xEjY4dGR10FAQW3Cohsag7gzZcGjTmhubJsWnbQzjZdsjdy2pfRb6Kf9/8JMRrIotQFxLo0F/RLpVpgVjLYIwXVcY4hMa7F/DA0rNyKFsU7GWItUpfhmqdW/jEEh4e5pLbav/yDFbiBF0=
Received: by 10.54.117.16 with SMTP id p16mr3864334wrc;
	Mon, 04 Jul 2005 09:23:26 -0700 (PDT)
Received: by 10.54.18.34 with HTTP; Mon, 4 Jul 2005 09:23:25 -0700 (PDT)
Message-ID: <cad70e5305070409234b4c6b83@mail.gmail.com>
Date: Mon, 4 Jul 2005 17:23:26 +0100
From: Jago Pearce <jago25@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <cad70e53050703013838fd0ee9@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <cad70e53050702182631ffbc22@mail.gmail.com>
	<42C795E6.3010704@yahoo.fr>
	<cad70e53050703013838fd0ee9@mail.gmail.com>
Subject: Skip/Exit Grub?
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
X-List-Received-Date: Mon, 04 Jul 2005 16:30:26 -0000

Ok. Grub isn't doing what I need so I've thought of an alternative.

How do I exit grub to continue loading whatever is next in the BIOs? -
this would get around the problem.

Can't see this in the manual - and that wiki is still down:
http://www.autistici.org/grub/moin.cgi/FrontPage

Asides:=20
- My  SCSI card isn't a Adaptec AIC-7880, by the way, so that's not
and I think /boot/grub/device.map is ok too
- I hope I'm on the closest mailing list to the subject

On 7/3/05, Jago Pearce <jago25@gmail.com> wrote:
> Yes. I can't understand why but when I do that it just stops there,
> displaying the boot options with no error messages
>=20
> On 7/3/05, Vincent Pelletier <subdino2004@yahoo.fr> wrote:
> > -----BEGIN PGP SIGNED MESSAGE-----
> > Hash: SHA1
> >
> > Jago Pearce wrote:
> > > Therefore the next drive MBR should be (hd1,0) but that does work if =
I
> > > chainload to that.
> >
> > The next whole drive (containing the MBR) should be (hd1).
> > (hd1,0) is the first partition on it.
> >
> > Vincent Pelletier
> > -----BEGIN PGP SIGNATURE-----
> > Version: GnuPG v1.4.1 (GNU/Linux)
> >
> > iD8DBQFCx5XmFEQoKRQyjtURAjRLAJ4/HWJV+IR/r+VYs2DCE1R/uDm1GgCfY60R
> > 2NpaP8i6pENZQrJmR+Gnomk=3D
> > =3DqLF0
> > -----END PGP SIGNATURE-----
> >
> >
> >
> >
> >
> > _______________________________________________________________________=
____
> >
> > Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messen=
ger
> > T=E9l=E9chargez cette version sur http://fr.messenger.yahoo.com
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>


