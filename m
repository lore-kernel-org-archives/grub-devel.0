Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oe7n4-0007NR-He
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 10:39:26 -0400
Received: from [140.186.70.92] (port=49767 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oe7n0-0007JL-Rk
	for grub-devel@gnu.org; Wed, 28 Jul 2010 10:39:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oe7mz-0008HV-3X
	for grub-devel@gnu.org; Wed, 28 Jul 2010 10:39:22 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:63841)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oe7my-0008HO-Ro
	for grub-devel@gnu.org; Wed, 28 Jul 2010 10:39:21 -0400
Received: by fxm20 with SMTP id 20so1405375fxm.0
	for <grub-devel@gnu.org>; Wed, 28 Jul 2010 07:39:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=EBH3TnYjkMtfW4nFZ9dynAlr79JqI2HTMEoQXOVOzD4=;
	b=u31CS7v7l8XO7ReVLUq7yPBMbtrnkWPmrLDUAz6ex6Zt0qKTza7bA/zC54GkLJny2L
	sk5CX4FuMcl91fFAOtZrKS4XyXYW4evtIFS1DP/sXuX282wa6Mm4Mp1AaiVJS68cQ5T8
	l6J1/7bGSGPJfDBp0sJAZQAt+tFuGBPnaMCtc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=lOCD+I4bqsPolYkgf3SMIVNgLOJ0Upq6kMvOo6tbIs+8Bg4JzR+o1y55izXh6YHPlQ
	CeDbS7ScEbwGHIKRheqsetVHXpGxKoLx95UyxDn072Q4QdTPpWrCQWBvHDPmcNxXPSP4
	nVN+sPV80pcPYSCD6kE4yOTTko5ebrCTZZ0Pg=
Received: by 10.223.111.200 with SMTP id t8mr10097119fap.31.1280327960093;
	Wed, 28 Jul 2010 07:39:20 -0700 (PDT)
Received: from debian.bg45.phnet (vpn-global-165-dhcp.ethz.ch
	[129.132.211.165])
	by mx.google.com with ESMTPS id c5sm2600295fac.43.2010.07.28.07.39.18
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 28 Jul 2010 07:39:18 -0700 (PDT)
Message-ID: <4C504115.30104@gmail.com>
Date: Wed, 28 Jul 2010 17:39:17 +0300
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.10) Gecko/20100620 Icedove/3.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20100723215344.GA11614@pina.cat> <20100723215958.GA12105@pina.cat>
In-Reply-To: <20100723215958.GA12105@pina.cat>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3EDBE99EB8FCC6F38E93F2B5"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: gnulib argp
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
X-List-Received-Date: Wed, 28 Jul 2010 14:39:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3EDBE99EB8FCC6F38E93F2B5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07/24/2010 12:59 AM, Carles Pina i Estany wrote:
> Hello,
>
> Some time ago we talked about importing argp (to make it easier to add
> gettext support for the --help strings):
>
> http://lists.gnu.org/archive/html/grub-devel/2010-03/msg00100.html
>
> I see that Vladimir imported gnulib argp module in revno 2282, so shoul=
d
> be ready to use in Grub.
>
> Colin showed an example:
> http://lists.gnu.org/archive/html/grub-devel/2010-03/msg00109.html
>
> http://bazaar.launchpad.net/~cjwatson/man-db/trunk/annotate/head%3A/src=
/lexgrog_test.c
>
> Any other thoughts about that? I can implement it in some Grub utility
> to see how it goes. Actually I thought that Vladimir did but I cannot
> find it.
>
> Cheers,
>
>  =20
http://lists.gnu.org/archive/html/grub-devel/2010-04/msg00025.html

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig3EDBE99EB8FCC6F38E93F2B5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkxQQRUACgkQNak7dOguQgnoTwEAiAAcDkkbCGzN1gPT1GkcW7hL
/xyDmwnT0HoWAdyD6jkA/jb0FQbEN+LOxj6F2eCasaRAj94WrbG4qMPQIMtNUSAL
=CqPw
-----END PGP SIGNATURE-----

--------------enig3EDBE99EB8FCC6F38E93F2B5--

