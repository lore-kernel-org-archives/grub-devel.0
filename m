Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PU4kM-0006Ww-9o
	for mharc-grub-devel@gnu.org; Sat, 18 Dec 2010 16:55:22 -0500
Received: from [140.186.70.92] (port=47178 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PU4js-0006QF-6X
	for grub-devel@gnu.org; Sat, 18 Dec 2010 16:55:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PU4i1-0003Ir-0J
	for grub-devel@gnu.org; Sat, 18 Dec 2010 16:54:40 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:62829)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PU4i0-0003HV-KP
	for grub-devel@gnu.org; Sat, 18 Dec 2010 16:52:56 -0500
Received: by wwb17 with SMTP id 17so1821830wwb.30
	for <grub-devel@gnu.org>; Sat, 18 Dec 2010 13:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=5d6Vzqsi2qqOci+5tswfOg+MGfu/KnoNC4pnerZ/z3o=;
	b=Eq03YEMHbAVpllbNJHIW13Wz7sXP6um7aRZ7dA93ufLCbxJ1Yn+2NH/ldFuefLPVcO
	B4AlLRKhIOR52CuO0WLFSrqCXBMI3eNjr8spV4UDpmfjNI5q+FOSZYj1f/1Hx8krJJVe
	JH2dkvg62QN5egDAg7TdXuqij9Sl1GUrs7v+Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Z5HRoyDKih5LDSPP/fm3xyKv5yBZ+MU/GMbSdNBstrUyc/MYKhkGdbcQsKTW+63G4V
	/hZwBkAVCMAEWpHDPJJueQWnJfvS7qw8jrquWyfZhvAGmsgve5SnX/Ua+aFp+XIJzVEF
	YZDyz6raFE0aFKc9eljyAsabPjArGGprU0Z8o=
Received: by 10.216.20.141 with SMTP id p13mr5902849wep.102.1292709175440;
	Sat, 18 Dec 2010 13:52:55 -0800 (PST)
Received: from debian.bg45.phnet (229-110.62-81.cust.bluewin.ch
	[81.62.110.229])
	by mx.google.com with ESMTPS id f52sm986407wes.35.2010.12.18.13.52.53
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 18 Dec 2010 13:52:54 -0800 (PST)
Message-ID: <4D0D2D33.1050903@gmail.com>
Date: Sat, 18 Dec 2010 22:52:51 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101211 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4D0D2604.5060607@cfl.rr.com>
In-Reply-To: <4D0D2604.5060607@cfl.rr.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3FD81193E615BEA2932AADE7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Altering the font size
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
X-List-Received-Date: Sat, 18 Dec 2010 21:55:21 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3FD81193E615BEA2932AADE7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/18/2010 10:22 PM, Phillip Susi wrote:
> When using higher resolutions in gfxterm, the default font is a bit
> small.  It looks like the default size grub-mkfont uses is 16, so I
> tried rebuilding my own larger version of unicode.pf2 with --size=3D32.=

> It makes no difference.  The output file is not any larger and when
> grub loads it at boot time it looks exactly the same.  I also tried
> --size=3D64.  I used /usr/share/fonts/X11/misc/unifont.pcf.gz as the
> grub wiki suggests for the source.
The only problem on GRUB side was ignoring errors from
FT_Set_Pixel_Sizes. The underlying problem is that freetype is unable to
scale bitmap fonts like unifont. You can either take the issue to
freetype devs or use TTF fonts (TTF font of unifont is available)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig3FD81193E615BEA2932AADE7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0NLTMACgkQNak7dOguQgkaagEAmQr9uIgG0FgyUt0vZl0xJo13
jsPG523g1Iy9diccTJAA/1DnEA8mll91q9u13+3VkA0AnMWcFO5qkTFYz7crJvZy
=7s5z
-----END PGP SIGNATURE-----

--------------enig3FD81193E615BEA2932AADE7--

