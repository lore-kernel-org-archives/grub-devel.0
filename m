Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NOHbZ-0007lQ-S6
	for mharc-grub-devel@gnu.org; Fri, 25 Dec 2009 16:21:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NOHbX-0007iy-61
	for grub-devel@gnu.org; Fri, 25 Dec 2009 16:21:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NOHbS-0007gL-OX
	for grub-devel@gnu.org; Fri, 25 Dec 2009 16:21:46 -0500
Received: from [199.232.76.173] (port=48634 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NOHbS-0007gI-Im
	for grub-devel@gnu.org; Fri, 25 Dec 2009 16:21:42 -0500
Received: from moutng.kundenserver.de ([212.227.17.9]:59391)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NOHbS-0003hU-6L
	for grub-devel@gnu.org; Fri, 25 Dec 2009 16:21:42 -0500
Received: from [85.180.33.184] (e180033184.adsl.alicedsl.de [85.180.33.184])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0M83Dl-1OAd2D0wnB-00vVKc; Fri, 25 Dec 2009 22:21:40 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <12617757591183012492@webmail.mandic.com.br>
References: <12617757591183012492@webmail.mandic.com.br>
Content-Type: text/plain; charset="UTF-8"
Date: Fri, 25 Dec 2009 22:21:39 +0100
Message-ID: <1261776099.7932.4.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.29.3.2 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX18Qj1s3MT9OGWa6yhNNLtkhyeuQqx6PU6if4kj
	xHJ+45pq4TFy21NXZ4Ofr9PFj9Xg+bnk4oTbeu/vXpiabn1fmY
	2jB5qo37MmGSn6mBuwTmPIcNnw5emD/
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub is the bootloader used on Win7?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 25 Dec 2009 21:21:47 -0000

Am Freitag, den 25.12.2009, 19:15 -0200 schrieb Renato S.Yamane:
> =E2=80=8BHi,
>=20
> I=C2=B4m a GNU/Linux user, but I have a computer with Windows too (fresh
> install, with NO Linux installed)
>=20
> Recently, my RAID5 failed, sometimes I get a corrupetd system and I
> see Windows loading GRUB!
>=20
> Anyone now if Windows7 is using Grub as default bootloader (because I
> don=C2=B4t believe that Grub is installed on my BIOS)?
>=20
> - This is the first message error:
> http://img31.imageshack.us/img31/7215/img0227s.jpg
>=20
> - When I press "Enter" I see this:
> http://img10.imageshack.us/img10/5285/img0225jm.jpg
>=20
> - And this is the commands available:
> http://img85.imageshack.us/img85/7056/img0229w.jpg
>=20
> Best regards and Merry Christimas!
> Renato S. Yamane

Official Windows 7 from Microsoft unmodified, i.e. not some preinstalled
OEM Version does clearly not use GRUB4DOS nor plain GRUB Legacy nor GRUB
2.
They still use bootmgr which they introduced with Vista, which is
basically though the old ntldr from NT4/2000/XP just a bit modified.

GRUB4DOS by the way is just a fork of GRUB and not made by us neither
supported on this list.

--=20
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



