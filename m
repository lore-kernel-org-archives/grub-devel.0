Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SjcZK-00022V-Pl
	for mharc-grub-devel@gnu.org; Tue, 26 Jun 2012 16:41:02 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48216)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SjcZH-00022F-Q2
	for grub-devel@gnu.org; Tue, 26 Jun 2012 16:41:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SjcZF-0000Qn-W0
	for grub-devel@gnu.org; Tue, 26 Jun 2012 16:40:59 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:51733)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SjcZF-0000Q6-Mz
	for grub-devel@gnu.org; Tue, 26 Jun 2012 16:40:57 -0400
Received: by wefh52 with SMTP id h52so291305wef.0
	for <grub-devel@gnu.org>; Tue, 26 Jun 2012 13:40:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=zAuOvacQymL+E8Tys9rNy3/PI4M5kVPDFiBcBps5YKo=;
	b=i0EzUePTRN3mQU5x8afZvtaAovyfB+8LAzlhFpYojdziRSheB2hWjVbpXE2JofMzVc
	QZTR5ZU43pQO40g3Nhw+54sxqN3+wKyI5f7Weutl1kbqOrepD6idF2Hxtj2Pu3In6rLD
	ULp4YQ/JjSozmBgE1x2nsdeJ79jQuSh132G3SlTWPGgppTDnm9/1GjUStRXJNe5T3hWb
	h4d23lI8ka9TOlPCBdKgAJte/OujKWQIOeNgD+rR18nsu9PfNWsElOHmeZg8wxogmwSJ
	NkGxvWKtyCxC4T71mdVJc8r3Fk8pNsDn5mmQV8sb5+TF1uCnQ3HH13GZQ/B3NQaC1EQl
	0dxQ==
Received: by 10.216.143.206 with SMTP id l56mr2886wej.15.1340743255394;
	Tue, 26 Jun 2012 13:40:55 -0700 (PDT)
Received: from debian.x201.phnet (140-33.203-62.cust.bluewin.ch.
	[62.203.33.140])
	by mx.google.com with ESMTPS id n6sm11380058wie.7.2012.06.26.13.40.53
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 26 Jun 2012 13:40:53 -0700 (PDT)
Message-ID: <4FEA1E53.5030502@gmail.com>
Date: Tue, 26 Jun 2012 22:40:51 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.5) Gecko/20120624 Icedove/10.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Fix print messages
References: <EA1CD4FA-6DC5-4D6D-B27C-DFC2AF5E1791@zetam.org>
In-Reply-To: <EA1CD4FA-6DC5-4D6D-B27C-DFC2AF5E1791@zetam.org>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF07C9FAA99DD73CB30F20FDD"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Tue, 26 Jun 2012 20:41:01 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF07C9FAA99DD73CB30F20FDD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.06.2012 20:04, Yves Blusseau wrote:

> Hi,
>=20
> The attached patch fixes the printing of help messages on platform that=
 have a shell that don't support the -n option in the built-in echo comma=
nd.
>=20

Other than the bad capitalisation in log entry, go ahead.

> Yves.
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigF07C9FAA99DD73CB30F20FDD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/qHlMACgkQNak7dOguQgnnCQD/ZHREeV8Z0Os7D2/8g0xGi1P5
I9x1FUCKIZDP596o6DMA/2UiZywMPMRKewfm0PKjEudjZV3cXb5OCcrnAzisMFZm
=WlDg
-----END PGP SIGNATURE-----

--------------enigF07C9FAA99DD73CB30F20FDD--

