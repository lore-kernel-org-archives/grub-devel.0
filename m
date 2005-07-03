Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dp0K5-0004lW-2Q
	for mharc-grub-devel@gnu.org; Sun, 03 Jul 2005 04:59:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dp0Jx-0004jY-55
	for grub-devel@gnu.org; Sun, 03 Jul 2005 04:59:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dp0Js-0004hT-Lk
	for grub-devel@gnu.org; Sun, 03 Jul 2005 04:59:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dp0Jr-0004Vs-EM
	for grub-devel@gnu.org; Sun, 03 Jul 2005 04:59:19 -0400
Received: from [64.233.184.205] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dp059-0007Yc-Qe
	for grub-devel@gnu.org; Sun, 03 Jul 2005 04:44:07 -0400
Received: by wproxy.gmail.com with SMTP id 71so582124wri
	for <grub-devel@gnu.org>; Sun, 03 Jul 2005 01:38:25 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:reply-to:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tnf3zrhDyGInPIsBMSF9if2tSHLso2xIaNK4EVc1hpGWQLFMbadgdwSstfb2njZclfWxl3xqnFTMK8KGNlUy7eQOaGGpHxYrwearrVEYPSxBe9iqSLydefusqrz4i3IGAn/f7CDK9hHwKGcDS431s07/t70C1XwEPzd4st7BvH4=
Received: by 10.54.117.16 with SMTP id p16mr2912066wrc;
	Sun, 03 Jul 2005 01:38:24 -0700 (PDT)
Received: by 10.54.18.34 with HTTP; Sun, 3 Jul 2005 01:38:24 -0700 (PDT)
Message-ID: <cad70e53050703013838fd0ee9@mail.gmail.com>
Date: Sun, 3 Jul 2005 09:38:24 +0100
From: Jago Pearce <jago25@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <42C795E6.3010704@yahoo.fr>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <cad70e53050702182631ffbc22@mail.gmail.com>
	<42C795E6.3010704@yahoo.fr>
Subject: Re: Boot from SCSI, chainload to IDE?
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
X-List-Received-Date: Sun, 03 Jul 2005 08:59:28 -0000

Yes. I can't understand why but when I do that it just stops there,
displaying the boot options with no error messages

On 7/3/05, Vincent Pelletier <subdino2004@yahoo.fr> wrote:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
>=20
> Jago Pearce wrote:
> > Therefore the next drive MBR should be (hd1,0) but that does work if I
> > chainload to that.
>=20
> The next whole drive (containing the MBR) should be (hd1).
> (hd1,0) is the first partition on it.
>=20
> Vincent Pelletier
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v1.4.1 (GNU/Linux)
>=20
> iD8DBQFCx5XmFEQoKRQyjtURAjRLAJ4/HWJV+IR/r+VYs2DCE1R/uDm1GgCfY60R
> 2NpaP8i6pENZQrJmR+Gnomk=3D
> =3DqLF0
> -----END PGP SIGNATURE-----
>=20
> =09
>=20
> =09
> =09=09
> _________________________________________________________________________=
__
>=20
> Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenge=
r=20
> T=E9l=E9chargez cette version sur http://fr.messenger.yahoo.com
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


