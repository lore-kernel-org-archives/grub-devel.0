Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PYfTl-0000lc-Kj
	for mharc-grub-devel@gnu.org; Fri, 31 Dec 2010 08:57:13 -0500
Received: from [140.186.70.92] (port=51204 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PYfTj-0000lO-A4
	for grub-devel@gnu.org; Fri, 31 Dec 2010 08:57:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PYfTi-0006oJ-5M
	for grub-devel@gnu.org; Fri, 31 Dec 2010 08:57:11 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:60290)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PYfTi-0006oC-0p
	for grub-devel@gnu.org; Fri, 31 Dec 2010 08:57:10 -0500
Received: by wyj26 with SMTP id 26so12192992wyj.0
	for <grub-devel@gnu.org>; Fri, 31 Dec 2010 05:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=eL27Hss8vj8/jlkLOCqrS1Z8gGe3hnPnkmgQXRSaHxg=;
	b=LrFHmGhlZt0Y1d9UCaHgS7tl2zIATVs1Cwp8sjobDXj+Vv5c/m8GpzxLjUjCiYwQS9
	LwVughtFQ1kgTagj5QJQ0WkCG+G1k4Hw1Vm7TZQ2bMBwWDNzg0scqsQHw2W6Vr8qiSvR
	PBqAT8SxobYuZWveRnUlUwUzcprR+cBohXMGQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=tLCAhkkjNkyecb3o0Aj8OugMEBv/qkmbsKlIdTA0dw3vTXAMaGsHFrKai0X76cAkGc
	BQsrbWPo0Aznm9wzcaoKqmJn1un7PflJMfudIUibo42Lvn7/dtmXrktEG4rSkq5a5/Dj
	gQ0eG4K4ChRUARDBzQGLelLWQT9D+0ho+Y0Io=
Received: by 10.227.134.206 with SMTP id k14mr3755475wbt.5.1293803828739;
	Fri, 31 Dec 2010 05:57:08 -0800 (PST)
Received: from debian.bg45.phnet (76-57.203-62.cust.bluewin.ch [62.203.57.76])
	by mx.google.com with ESMTPS id
	m10sm11798088wbc.16.2010.12.31.05.57.04
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 31 Dec 2010 05:57:07 -0800 (PST)
Message-ID: <4D1DE11B.7000600@gmail.com>
Date: Fri, 31 Dec 2010 14:56:43 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <201012300629.oBU6TcSp022378@m5p.com>
In-Reply-To: <201012300629.oBU6TcSp022378@m5p.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig47C15CE780475D693B14B7D7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Small Bug in grub-core/partmap/amiga.c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 31 Dec 2010 13:57:12 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig47C15CE780475D693B14B7D7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/30/2010 07:29 AM, ehem+grub@m5p.com wrote:
> Alas, AmigaOS has mostly passed beyond the veil, but one can still find=

> small bugs sometimes:
>
> =3D=3D=3D modified file 'grub-core/partmap/amiga.c'
> --- grub-core/partmap/amiga.c	2010-03-26 14:44:13 +0000
> +++ grub-core/partmap/amiga.c	2010-12-30 06:25:26 +0000
> @@ -87,7 +87,7 @@
>        if (grub_disk_read (disk, pos, 0, sizeof (rdsk), &rdsk))
>  	return grub_errno;
> =20
> -      if (grub_strcmp ((char *) rdsk.magic, "RDSK") =3D=3D 0)
> +      if (grub_strncmp ((char *) rdsk.magic, "RDSK", sizeof(rdsk.magic=
)) =3D=3D 0)
>  	{
>  	  /* Found the first PART block.  */
>  	  next =3D grub_be_to_cpu32 (rdsk.partitionlst);
>
>
> I both like and dislike using strcmp() for this purpose. I kind of like=

> keeping it as a string, but strcmp()...   Anyway, minimal solution.
>
>  =20
Nice catch. I fixed it by using the correct grub_memcmp.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig47C15CE780475D693B14B7D7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0d4RwACgkQNak7dOguQgkQswEAkgcXmJFNfb08AOztrfu3uP4V
O4RKHm7xe/s5DZdDRtMBAIWBAkGY3M8nc6UvIb6dRKj+YY3yfj2szUhAGSCBTARY
=l4/N
-----END PGP SIGNATURE-----

--------------enig47C15CE780475D693B14B7D7--

