Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kw02R-0006eh-QU
	for mharc-grub-devel@gnu.org; Fri, 31 Oct 2008 15:52:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kw02P-0006cs-JS
	for grub-devel@gnu.org; Fri, 31 Oct 2008 15:52:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kw02N-0006bL-5K
	for grub-devel@gnu.org; Fri, 31 Oct 2008 15:52:04 -0400
Received: from [199.232.76.173] (port=47334 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kw02M-0006b4-O0
	for grub-devel@gnu.org; Fri, 31 Oct 2008 15:52:02 -0400
Received: from gateway12.websitewelcome.com ([67.18.22.86]:52190)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1Kw02M-00016Y-LV
	for grub-devel@gnu.org; Fri, 31 Oct 2008 15:52:02 -0400
Received: (qmail 2930 invoked from network); 31 Oct 2008 20:02:45 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway12.websitewelcome.com with SMTP; 31 Oct 2008 20:02:45 -0000
Received: from spk.venturedesignservices.com ([65.61.115.34]:44369
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>)
	id 1Kw02I-0004ZD-Dj; Fri, 31 Oct 2008 14:51:58 -0500
Date: Fri, 31 Oct 2008 12:50:32 -0700
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081031125032.13ab8b06@gibibit.com>
In-Reply-To: <c56587950810311131w29365e5cp7c6bc7c27c38edc2@mail.gmail.com>
References: <20080901092753.3918cf73@gamma.lan>
	<20081004214640.5ab21f53@gibibit.com> <48E87FB9.8070603@nic.fi>
	<20081030121106.4efffecc@gibibit.com>
	<20081030205736.7e080a5e@gibibit.com>
	<c56587950810311131w29365e5cp7c6bc7c27c38edc2@mail.gmail.com>
X-Mailer: Claws Mail 3.6.1 (GTK+ 2.14.4; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/3YG2w/_bOTyXm+Nj_TenW7a";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: mttza1@gmail.com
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
X-List-Received-Date: Fri, 31 Oct 2008 19:52:05 -0000

--Sig_/3YG2w/_bOTyXm+Nj_TenW7a
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Fri, 31 Oct 2008 18:31:31 +0000
"Matt Sturgeon" <mttza1@gmail.com> wrote:

> will all these fonts be included in the next release of GRUB 2?

Probably not; the licenses may not be compatible with GPLv3.  These
fonts are ones that came with X.Org on my system, and I just exported
them to BDF files with 'xmbdfed' and then converted the BDF files to
PF2 files with the GRUB font converter.

Some of the fonts I used during my development of the graphical menu
system are from the "Artwiz" bitmap font collection, which is a set of
several fonts, but most all quite small in size (really no selection of
font size within a font).

I haven't spent a lot of time seeking out good free fonts that we could
include in GRUB.  I use the fabulous Liberation TrueType fonts on my
desktop, but these are outline fonts, not bitmap fonts.  I tried
creating a bitmap font from some decent TrueType outline fonts using
xmbdfed, but the results were quite ugly, so I gave up on that.

Regards,
Colin

--Sig_/3YG2w/_bOTyXm+Nj_TenW7a
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkkLYYoACgkQokx8fzcGbYdQ3wCfWI9RHnnmKUNLg+tFnxTH5/Qc
yScAoIEchh/+B1Yw3/E9uyIcUiGrHpom
=6OCQ
-----END PGP SIGNATURE-----

--Sig_/3YG2w/_bOTyXm+Nj_TenW7a--


