Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SgxPq-0004fl-Fq
	for mharc-grub-devel@gnu.org; Tue, 19 Jun 2012 08:20:14 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44511)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SgxPg-0004aa-1s
	for grub-devel@gnu.org; Tue, 19 Jun 2012 08:20:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SgxPa-0005SV-HI
	for grub-devel@gnu.org; Tue, 19 Jun 2012 08:20:03 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:39771)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SgxPa-0005S7-7i
	for grub-devel@gnu.org; Tue, 19 Jun 2012 08:19:58 -0400
Received: by wefh52 with SMTP id h52so5592588wef.0
	for <grub-devel@gnu.org>; Tue, 19 Jun 2012 05:19:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=0zh6wE6y8j+V9aakY7Lluy7EmvLNjyzW4Tg0gzdnD6U=;
	b=p+Y7Xo4KoQn6qyybCZTPNU68AfGckePXN8WvQC6q2nsH6dS+6wHPmJI+scmT3RQFtx
	y8rA3BFH5qZ/qqyD+10c5XY57mIB2QYz/45EcvBYqZIxInfGzWRXK7cE+g+vv2iRW4iT
	1eyd42hVGWcXTp+ujmmW7l8ruYVLZ075j/mcQUTJiJg9M622cP7Ya7oCL8ojtRB1RYj6
	gQWIbaotaQtOgmYxXBeOSHgWBTi4VFwiD8MSMXcOs/elUbczkU/wvhQz+AdiAOh6pEue
	B3EVK7Rh7bnhVkqQ4FvnTFRdeTL7V7i+9DHnu17SUS4UX0F+ArGvmg/dN5xA3LDpnD9j
	PBpg==
Received: by 10.180.24.68 with SMTP id s4mr3073515wif.4.1340108395477;
	Tue, 19 Jun 2012 05:19:55 -0700 (PDT)
Received: from debian.x201.phnet (67-232.197-178.cust.bluewin.ch.
	[178.197.232.67])
	by mx.google.com with ESMTPS id dg2sm58665179wib.4.2012.06.19.05.19.52
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 19 Jun 2012 05:19:54 -0700 (PDT)
Message-ID: <4FE06E5F.5050204@gmail.com>
Date: Tue, 19 Jun 2012 14:19:43 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.4) Gecko/20120510 Icedove/10.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] '.' causes wildcard expansion
References: <4FD59694.3080600@comcast.net> <4FD91756.9080200@comcast.net>
In-Reply-To: <4FD91756.9080200@comcast.net>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig54AA7CEA459DED1E0D425609"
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
X-List-Received-Date: Tue, 19 Jun 2012 12:20:13 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig54AA7CEA459DED1E0D425609
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 14.06.2012 00:42, Robert Mabee wrote:

> Having second thoughts.  Where I suggested taking out this call
>=20
>> -      else if (isregexop (ch))
>> +      else if (ch =3D=3D '*')    /* only wildcard currently implement=
ed */
> I should have just taken the extraneous '.' out of isregexop.  That wou=
ld
> make it slightly simpler to add the remaining shell wildcards ('?' and =
'[')
> when desired.
>=20
> '[' already works, if there's also a * to trigger expansion, with the s=
mall
> bug that special chars within [] still get escaped or translated so the=
 set
> may include an unexpected '.' or '\'.
>=20

I've fixed these problems AFAICT now. Can you confirm?

> Other regex chars also work, which probably should be counted as a
> bug.  I assume the eventual goal is to behave just like a common shell.=

>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig54AA7CEA459DED1E0D425609
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/gbl8ACgkQNak7dOguQgnLcQD8CL3fP1DcofhLxNtoACh2Jjz0
lOqTUzc1d8oRLC8PGrIA/Rr1dc+5y6YEzh73fvHlQwOBbiejlz35yS9gk+IS6Ndg
=yRX8
-----END PGP SIGNATURE-----

--------------enig54AA7CEA459DED1E0D425609--

