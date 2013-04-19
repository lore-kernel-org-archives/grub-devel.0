Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UTAEE-0005gf-Hv
	for mharc-grub-devel@gnu.org; Fri, 19 Apr 2013 08:15:46 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56662)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UTAEB-0005gX-9n
	for grub-devel@gnu.org; Fri, 19 Apr 2013 08:15:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UTAEA-0000HD-1I
	for grub-devel@gnu.org; Fri, 19 Apr 2013 08:15:43 -0400
Received: from mail-la0-x230.google.com ([2a00:1450:4010:c03::230]:35428)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UTAE9-0000H0-Q2
	for grub-devel@gnu.org; Fri, 19 Apr 2013 08:15:41 -0400
Received: by mail-la0-f48.google.com with SMTP id fq13so2370739lab.7
	for <grub-devel@gnu.org>; Fri, 19 Apr 2013 05:15:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type;
	bh=wXTVDDH29y1BdfxlIwELwB+LT2qDT6qlcB3BPsg4CZw=;
	b=JHm633TlMAMvT5Ry0DTiqxbgBcFDAk5sERtm1kjCDSufVC5a+WB6UZKZZyPGPHLVPH
	pH0rjbPgQvuNwsbMOMKZp14X98Dktfr+iYY/K6UkIOmXkfrTsVap1ow5Wn2YE6qDXSHJ
	gpvt62HWbVxmLs0DIVhqMOnziA6aTCrmj76NkFKjT1SaZ/mmKans/+14V+bS4eLwThCa
	wDeMyilqOAoej3om2b4pJrXrR+uml+2l52gJW72HufAGhpIYAnfns8r/Xf0yTaKTK/m5
	two1z6+f1gawBx6gnPMwrVQyRlsq/kvgZfNbRLH4CvN1doPFXpgYzOI564mWMDtrfaEZ
	df2g==
X-Received: by 10.112.136.10 with SMTP id pw10mr7892967lbb.61.1366373740762;
	Fri, 19 Apr 2013 05:15:40 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id u2sm4232471lag.7.2013.04.19.05.15.39
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 19 Apr 2013 05:15:40 -0700 (PDT)
Date: Fri, 19 Apr 2013 16:15:35 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] 30_os-prober: add $onstr ot top level Linux entries too
Message-ID: <20130419161535.52722911@opensuse.site>
In-Reply-To: <5165E423.3000802@gmail.com>
References: <1365147045-4958-1-git-send-email-arvidjaar@gmail.com>
	<5165E423.3000802@gmail.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/52kGCU=iU1hTVgaMRZlHbnH";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Apr 2013 12:15:44 -0000

--Sig_/52kGCU=iU1hTVgaMRZlHbnH
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Thu, 11 Apr 2013 00:13:55 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 05.04.2013 09:30, Andrey Borzenkov wrote:
>=20
> > This fixes two issues
> >=20
> > 1. It visually distinguishes between multiple installations of the
> > same OS version. Currently all of them get identical titles.
>=20
> Go ahead
>=20

OK, as I missed one place in my previous patch, I took liberty to fix
it and push directly to test commit procedure.

One question - is commit message taken from ChangeLog or has to be
supplied directly? They are always the same and it looks a bit silly to
duplicate them in two places.

--Sig_/52kGCU=iU1hTVgaMRZlHbnH
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlFxNWoACgkQR6LMutpd94w5/wCeNurOLv3FQ/JRh5cL0YzVExRD
CNEAn0eN3yV3HV4e1iOATFeXsYeYXIS2
=8oh8
-----END PGP SIGNATURE-----

--Sig_/52kGCU=iU1hTVgaMRZlHbnH--

