Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxSv4-0003Lh-7A
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 15:54:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxSv2-0003LI-DN
	for grub-devel@gnu.org; Tue, 04 Nov 2008 15:54:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxSv0-0003Kp-S6
	for grub-devel@gnu.org; Tue, 04 Nov 2008 15:54:31 -0500
Received: from [199.232.76.173] (port=48086 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxSv0-0003Km-LS
	for grub-devel@gnu.org; Tue, 04 Nov 2008 15:54:30 -0500
Received: from gateway02.websitewelcome.com ([69.56.236.20]:35780)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KxSv0-0007tV-V4
	for grub-devel@gnu.org; Tue, 04 Nov 2008 15:54:31 -0500
Received: (qmail 11840 invoked from network); 4 Nov 2008 21:12:09 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway02.websitewelcome.com with SMTP; 4 Nov 2008 21:12:09 -0000
Received: from c-67-185-177-95.hsd1.wa.comcast.net ([67.185.177.95]:39164
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>)
	id 1KxSur-000409-Ug; Tue, 04 Nov 2008 14:54:22 -0600
Date: Tue, 4 Nov 2008 12:52:51 -0800
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081104125251.7fe50fdb@gibibit.com>
In-Reply-To: <20081104203138.GA28476@thorin>
References: <20080901092753.3918cf73@gamma.lan>
	<20081004214640.5ab21f53@gibibit.com> <48E87FB9.8070603@nic.fi>
	<20081030121106.4efffecc@gibibit.com>
	<20081030205736.7e080a5e@gibibit.com>
	<c56587950810311131w29365e5cp7c6bc7c27c38edc2@mail.gmail.com>
	<20081031125032.13ab8b06@gibibit.com> <4910AE5A.8050004@nic.fi>
	<20081104203138.GA28476@thorin>
X-Mailer: Claws Mail 3.6.1 (GTK+ 2.14.4; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/E/lYuJPAX9FHpgmlokQhty.";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: rmh@aybabtu.com
Subject: Re: [PATCH] GSoC #10 new font engine (UTF-8 support+bugfix)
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
X-List-Received-Date: Tue, 04 Nov 2008 20:54:33 -0000

--Sig_/E/lYuJPAX9FHpgmlokQhty.
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 4 Nov 2008 21:31:38 +0100
Robert Millan <rmh@aybabtu.com> wrote:

> On Tue, Nov 04, 2008 at 10:19:38PM +0200, Vesa J=C3=A4=C3=A4skel=C3=A4ine=
n wrote:
> >=20
> > Font issue is actually a bit problematic. At least there has to be
> > some font somewhere that we can give to users so they can actually
> > use graphical terminal :)
> >=20
> > Are there any free fonts that we can use ?
>=20
> Isn't unifont good enough?  The Debian packages have been using that
> for ages.

For graphical terminal, yes, but for a nice theme as users will expect
we need multiple font sizes, as well as proportional fonts.

I am sure there are additional free bitmap fonts we can use, I just
haven't had a chance to look into it in detail yet.

Regards,
Colin

--Sig_/E/lYuJPAX9FHpgmlokQhty.
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkkQtiYACgkQokx8fzcGbYfJ0QCeLuQERpeeUeACbLUn1BoGVGRw
G0UAn2Loez/hE3up54zSXatG8BQyTVj/
=GkBI
-----END PGP SIGNATURE-----

--Sig_/E/lYuJPAX9FHpgmlokQhty.--


