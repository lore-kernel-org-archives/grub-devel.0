Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S6iGs-0006a1-8h
	for mharc-grub-devel@gnu.org; Sun, 11 Mar 2012 08:53:10 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50455)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6iGp-0006Zt-Lv
	for grub-devel@gnu.org; Sun, 11 Mar 2012 08:53:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6iGn-0005Fy-EO
	for grub-devel@gnu.org; Sun, 11 Mar 2012 08:53:07 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:44879)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6iGn-0005Fh-2k
	for grub-devel@gnu.org; Sun, 11 Mar 2012 08:53:05 -0400
Received: by werj55 with SMTP id j55so3015624wer.0
	for <grub-devel@gnu.org>; Sun, 11 Mar 2012 05:53:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=bpkyRkTU77VIEuHOzZ7goRAIt4u/0/GECSyLhbdi9mU=;
	b=hQ3GA46oj+GDHJYUFm1GFAnLn3l5W6iuvPb3pMF66TlEZgqER3BDpwvfj9jZa6WCsj
	Xm+fM4DzXlhAiTIYS3BAUJzQk7CJywuqH4m1YdiuK6xHN2Tphk68KOr1Cmo0o9Wwefd5
	riLLIGxjUJOIQVP7shwc1Gd0Y6iAg7cZ6VjK6mM8gOzlrI/dbJusuT7dsjVXKBC0onBJ
	oCYM+R74Zo8Wrva6dNpbyumUFBbCeZ5nJ0muYa708Ivmo8Cr0ccRUfwdde++l0uRqDet
	pIBMul7h81I2mX0nBHTnwEV4eaHcqZqYO6Cv1nu5ebu1Rp5aJ64pyeXuvJRRtl12Rh68
	/bDw==
Received: by 10.180.86.230 with SMTP id s6mr19481838wiz.16.1331470383113;
	Sun, 11 Mar 2012 05:53:03 -0700 (PDT)
Received: from fedora.x201.phnet (104-9.203-62.cust.bluewin.ch. [62.203.9.104])
	by mx.google.com with ESMTPS id ff2sm41911137wib.9.2012.03.11.05.53.00
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 11 Mar 2012 05:53:02 -0700 (PDT)
Message-ID: <4F5CA02B.5040008@gmail.com>
Date: Sun, 11 Mar 2012 13:52:59 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0) Gecko/20120131 Thunderbird/10.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Grub version variable in shell
References: <4F5C10A0.1060802@googlemail.com> <4F5C1321.1050403@gmail.com>
	<4F5C920D.7070808@googlemail.com>
In-Reply-To: <4F5C920D.7070808@googlemail.com>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig1AEBCA8057CE37B846F1C594"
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
X-List-Received-Date: Sun, 11 Mar 2012 12:53:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1AEBCA8057CE37B846F1C594
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 11.03.2012 12:52, Andreas Born wrote:
>
> Apart from that I guess it would be nice to have such a variable to
> display the version someplace or to check it. Yes, I know it is
> already displayed in multiple places, but I don't think in gfxmenus.=20
We can add a template @GRUB_WELCOME_STRING@ for gfxmenu

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig1AEBCA8057CE37B846F1C594
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9coCsACgkQNak7dOguQgkm4QD8D9KtKvSzCQkD1MVwmy8qTT+B
3c9Kk34W8cRlfjppMAYA/jlsqPFiGA0NUuQNwIhSHMbbjWzCx/O2akJL/i1QWklX
=RYr/
-----END PGP SIGNATURE-----

--------------enig1AEBCA8057CE37B846F1C594--

