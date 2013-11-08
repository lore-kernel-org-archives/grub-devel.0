Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Veijs-0006V3-P9
	for mharc-grub-devel@gnu.org; Fri, 08 Nov 2013 04:52:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34310)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Veijl-0006Tz-Ue
	for grub-devel@gnu.org; Fri, 08 Nov 2013 04:52:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Veijg-0007tY-60
	for grub-devel@gnu.org; Fri, 08 Nov 2013 04:52:21 -0500
Received: from mail-ea0-x230.google.com ([2a00:1450:4013:c01::230]:48450)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Veijf-0007qz-Ua
	for grub-devel@gnu.org; Fri, 08 Nov 2013 04:52:16 -0500
Received: by mail-ea0-f176.google.com with SMTP id m14so778383eaj.21
	for <grub-devel@gnu.org>; Fri, 08 Nov 2013 01:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=UvnBG4hLwpFKu/YyX/BxKSQqSPBneEKCjrcN2jgWjf0=;
	b=Hznkwb12T1mlHMG7465dPxRzDARWO/8NB2tj7UpETH2+7JHMkllaCrFAsedop78IDM
	Wg5iCyMiEBLxhlFR4qerGGXRliS2ojATj1ZvlYzQpdg+jbTJHyZyp4ePitkGkzZ/NEAf
	aG3ye/6kVuxqJJQDPjvukoZfk4Cm1LfaHBPiit7hB63PCFMtrbYJbjivLVvOvPP+jzna
	1+Ln31jDwykZMhHc9P8bxPLNmWVBtZ/2x5frrNXHcBMfIBs1gIGbGnZtMHTv7xWsgrVW
	quZt+n7uUFZz5P08I6kZhnd97mSKI8VY87alpxRALnCEIDTnwl8shJluE40ksMpq59mO
	DwRQ==
X-Received: by 10.14.180.73 with SMTP id i49mr1717725eem.55.1383904334306;
	Fri, 08 Nov 2013 01:52:14 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	u46sm20592369eep.17.2013.11.08.01.52.12 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 08 Nov 2013 01:52:13 -0800 (PST)
Message-ID: <527CB447.7060707@gmail.com>
Date: Fri, 08 Nov 2013 10:52:07 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Git master fails to compile on gcc 4.7
References: <20131108014413.08799111@crass-Ideapad-Z570>
In-Reply-To: <20131108014413.08799111@crass-Ideapad-Z570>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2EJVMWNLOHVFIAHLPTWMV"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::230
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
X-List-Received-Date: Fri, 08 Nov 2013 09:52:27 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2EJVMWNLOHVFIAHLPTWMV
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Fixed, thanks for reporting.
On 08.11.2013 08:44, Glenn Washburn wrote:
> I'm getting this error when compiling master with gcc 4.7.  I suspect
> this is because of the added gcc attribute on i386.
>=20
> ./grub.git/grub-core/lib/reed_solomon.c:385:1:
> error: conflicting types for
> =E2=80=98grub_reed_solomon_recover=E2=80=99 ./grub.git/grub-core/lib/re=
ed_solomon.c:56:1:
> note: previous declaration of =E2=80=98grub_reed_solomon_recover=E2=80=99=
 was here
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2EJVMWNLOHVFIAHLPTWMV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ8tEcACgkQmBXlbbo5nOvYWQD+J4txoEvk+McfNquQjnmbZR48
PNjBt8UGRDCNthfcoDUA+wb7G4QKZftkgItX+m+jpOzulvcFBhoeOC4A1nocW1w4
=84iq
-----END PGP SIGNATURE-----

------enig2EJVMWNLOHVFIAHLPTWMV--

