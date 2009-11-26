Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDiuz-00049m-Na
	for mharc-grub-devel@gnu.org; Thu, 26 Nov 2009 13:18:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDiuw-00045p-B2
	for grub-devel@gnu.org; Thu, 26 Nov 2009 13:18:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDiut-00041N-9M
	for grub-devel@gnu.org; Thu, 26 Nov 2009 13:18:08 -0500
Received: from [199.232.76.173] (port=53202 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDius-00040y-UV
	for grub-devel@gnu.org; Thu, 26 Nov 2009 13:18:06 -0500
Received: from gator297.hostgator.com ([74.53.228.114]:57174)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1NDius-0003NK-NR
	for grub-devel@gnu.org; Thu, 26 Nov 2009 13:18:06 -0500
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=default; d=gibibit.com;
	h=Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type;
	b=ChapNw92qURYqPlW82QBHFI72oylPf9/EtF5M2s9xS9bpy6ndLhcX1ft9f0utdRWEipL2AROCoXe+DBpR1KTMGBcQBANzQOcO4IzAfRmqj6V89iJIkeruGy994M+Mlex;
Received: from c-67-185-87-185.hsd1.wa.comcast.net ([67.185.87.185]:51541
	helo=svelte)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1NDiup-0005m8-Su; Thu, 26 Nov 2009 12:18:04 -0600
Date: Thu, 26 Nov 2009 10:18:00 -0800
From: Colin D Bennett <colin@gibibit.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091126101800.3f6971ba@svelte>
In-Reply-To: <1258827893.15387.16.camel@fz.local>
References: <4B07158F.2020404@gmail.com> <20091121154357.GA988@thorin>
	<20091121101701.72853d48@svelte>
	<1258827893.15387.16.camel@fz.local>
X-Mailer: Claws Mail 3.7.2 (GTK+ 2.18.3; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/zH5phh56YvyoXkjWNjiHKm+";
	protocol="application/pgp-signature"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: fzielcke@z-51.de
Subject: Re: gfxmenu available in experimental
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
X-List-Received-Date: Thu, 26 Nov 2009 18:18:11 -0000

--Sig_/zH5phh56YvyoXkjWNjiHKm+
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, 21 Nov 2009 19:24:53 +0100
Felix Zielcke <fzielcke@z-51.de> wrote:

> Am Samstag, den 21.11.2009, 10:17 -0800 schrieb Colin D Bennett:
> > On Sat, 21 Nov 2009 16:43:57 +0100
> > Robert Millan <rmh@aybabtu.com> wrote:
> >=20
> > > On Fri, Nov 20, 2009 at 11:17:51PM +0100, Vladimir
> > '=CF=86-coder/phcoder'
> > > Serbinenko wrote:
> > > > Example menu is available at
> > > > http://grub.gibibit.com/files/overlay_2009-07-19.tar.gz
> > >=20
> > > Colin, we would need to know more details about the theme support
> > > files.
> > >=20
> > > Are all the theme files in that tarball written by you?  Which
> > images
> > > did you make yourself?  I'm specially interested in the
> > > terminal-box ones.
> >=20
> > It would be easier perhaps if I list the elements that I did not
> > create:
> >=20
> > - The 'winter' background.
> > - The Ubuntu theme logo image/text.
> >=20
>=20
> What is with the fonts?
> Helvetica is IIRC a font MacOS shipped with (or was it previous
> Windows versions? At least my local Vista doestn't seem to have it)
> And New Century Schoolbook seems to be a commercial font.
> But what about all the other fonts you use?
> Like all the 4x6.pf2 etc. ones? or lime or kate?
=20
I don't know about my Helvetica font--it may just be a
different sans-serif font.  And New Century Schoolbook was somehow
provided by a Gentoo package, apparently.  If it's commerical I will
make sure to take it down.

The lime & kate fonts are from the GPL2'ed Artwiz fonts:
<http://artwizaleczapka.sourceforge.net/>

The 4x6, etc. fonts are the X.org stock bitmap fonts exported using
xmbfed.

Regards,
Colin

--Sig_/zH5phh56YvyoXkjWNjiHKm+
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAksOxlgACgkQokx8fzcGbYcJAQCbB0M3rhO27mfYgPyh7cbZmssB
h6MAnRpQ7Z4+SkoFIUbPk59YybBkdaq+
=SDeH
-----END PGP SIGNATURE-----

--Sig_/zH5phh56YvyoXkjWNjiHKm+--


