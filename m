Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PeRDV-0004Vz-13
	for mharc-grub-devel@gnu.org; Sun, 16 Jan 2011 06:56:17 -0500
Received: from [140.186.70.92] (port=45750 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PeRDS-0004Vo-PE
	for grub-devel@gnu.org; Sun, 16 Jan 2011 06:56:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PeRDR-00081X-Nc
	for grub-devel@gnu.org; Sun, 16 Jan 2011 06:56:14 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:52457)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PeRDR-00081S-JX
	for grub-devel@gnu.org; Sun, 16 Jan 2011 06:56:13 -0500
Received: by wwb17 with SMTP id 17so4330314wwb.30
	for <grub-devel@gnu.org>; Sun, 16 Jan 2011 03:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=kZUSTZTp6M60qT2WMPSPE/MNGENJQF3S5cEUX2aGt/Y=;
	b=I56P5KhoMc1bsbNqL7flBS1nGKxuk896ur0j3CfnX17W+Y8p+3FgldZLMNt5X82not
	coGgJeG0q3kaugakeN7YeJrjM7Zl0IDtbsfMyrofNWvggFCNNmxmX6hymttGTNZN1lEa
	gnBOb8i7cFoDITrqBArLgzUU5PbjndPRDS63w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=R6ko1B2xDFFAXr0hs9BihCG299QdQyJppZk66HHOPhkELHUuE7YoC8PYcb47Ecye/q
	HaLyF6w17UVcpGgn15IBdmdz9O2GAEHwy0M0+92dHKasHjVUuCD+LJpY5nEmdqgdkOVY
	N/I/WrYe6wvPtDHEAU00KKT/+N9krQJC6JzaE=
Received: by 10.216.90.79 with SMTP id d57mr1261555wef.65.1295178972280;
	Sun, 16 Jan 2011 03:56:12 -0800 (PST)
Received: from debian.x201.phnet (74-230.203-62.cust.bluewin.ch
	[62.203.230.74])
	by mx.google.com with ESMTPS id f52sm1744180wes.11.2011.01.16.03.56.09
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 16 Jan 2011 03:56:11 -0800 (PST)
Message-ID: <4D32DCD4.40300@gmail.com>
Date: Sun, 16 Jan 2011 12:56:04 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTik2ggAQF0RFkD=K1BdAODuGe2qwt3b+WZ-s23qq@mail.gmail.com>
In-Reply-To: <AANLkTik2ggAQF0RFkD=K1BdAODuGe2qwt3b+WZ-s23qq@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF793CFA1B29AC997B7EA1BA0"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bugs in GfxMenu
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
X-List-Received-Date: Sun, 16 Jan 2011 11:56:15 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF793CFA1B29AC997B7EA1BA0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/14/2011 01:54 AM, Matt Sturgeon wrote:
> Hi, as demonstrated by the attatched screenshots, the following key
> undesireble behaviour is beeing displayed by gfxmenu in GRUB 1.99:
>
> * No icons are beeing printed for Ubuntu (probobly all Operating System=
s)
>  =20
Icons have to be placed in $themedir/icons/
> * The selected pixmap is beeing drawn at a larger scale than the Boot M=
enu.
> * The boxes with pixmaps (Selected, Boot Menu and Terminal) should
> draw all content within the '_c.png' pixmap, as this is the center or
> "content" area or the pixmap - this is mainly noticed in the terminal,
> as the contend is printed OVER the north ('_n.png') pixmap.
>  =20
Could you attach the illustration of these 2 problems?
> *  The Terminal prints a black background, even though the '_c.png' is
> designed to be used as the content-background.
>  =20
terminal background is controlled separately by background_image right
now.  Better integration with themes is scheduled for next release
> Thanks for the good work.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF793CFA1B29AC997B7EA1BA0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0y3NQACgkQNak7dOguQgn1PgEAiI7ujBzwm0QK6jytrXlJYWZs
MBBDHH85HEsfNv/N2dIBAI/4Z+xcGn9qYpgO6H2CE9m30vV0aa2zKelDNYVnY5Bo
=gQjM
-----END PGP SIGNATURE-----

--------------enigF793CFA1B29AC997B7EA1BA0--

