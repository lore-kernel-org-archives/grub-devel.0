Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NyAS1-00033D-Cm
	for mharc-grub-devel@gnu.org; Sat, 03 Apr 2010 17:00:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NyARz-00031X-Mj
	for grub-devel@gnu.org; Sat, 03 Apr 2010 17:00:15 -0400
Received: from [140.186.70.92] (port=54298 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NyARy-00030Q-EZ
	for grub-devel@gnu.org; Sat, 03 Apr 2010 17:00:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NyARt-0004Tf-Al
	for grub-devel@gnu.org; Sat, 03 Apr 2010 17:00:14 -0400
Received: from mail-fx0-f212.google.com ([209.85.220.212]:36877)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NyARt-0004TX-3g
	for grub-devel@gnu.org; Sat, 03 Apr 2010 17:00:09 -0400
Received: by fxm4 with SMTP id 4so1247824fxm.26
	for <grub-devel@gnu.org>; Sat, 03 Apr 2010 14:00:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=0ro+2bW1uvI0Me6x/lC/1FNBDPAj1GZrsoag/9bW6Ik=;
	b=svLa79nZ/WMt2sFnXjnMDNsHa6IYv2NYl7lRaUTA4fuIu6pTHa/PeVv3poEK2/itGV
	tM5SxjNeT6mf70QO+DHcS8YxNlSRwQ9N2LqgFHpwAP5JnobzLmU1VGxXIH3fuKaKM3nH
	m4+cpCWF2VnnNMnd37tqPNl3qlG39EHhRsr6Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=MVQbnncSsw5oZUVDymjFaf79SDnjcQikefdD7blQkxlY2atbW6vd8y8xL6U2yrt3Rv
	+T/j0h/ZOKBA0twzN8izQpFCzBIJrKEtSxAWFbgeQm2K94uqForHToSbB5DGcjrZ9GC9
	IoMT+heGkTGWeyibjTV9pzHQtS+8T4RMDy0hQ=
Received: by 10.223.5.140 with SMTP id 12mr3725726fav.17.1270328407861;
	Sat, 03 Apr 2010 14:00:07 -0700 (PDT)
Received: from debian.bg45.phnet (57.92.63.81.cust.bluewin.ch [81.63.92.57])
	by mx.google.com with ESMTPS id 19sm23078016fkr.39.2010.04.03.14.00.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 03 Apr 2010 14:00:07 -0700 (PDT)
Message-ID: <4BB7AC4E.7090002@gmail.com>
Date: Sat, 03 Apr 2010 22:59:58 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <s2u46ebe57a1004031306l77b9aca0vaecb01cd151ebc4@mail.gmail.com>
	<4BB7A38E.5040805@gmail.com>
	<m2i46ebe57a1004031342x3659c3edqcccc344fdb59e62d@mail.gmail.com>
In-Reply-To: <m2i46ebe57a1004031342x3659c3edqcccc344fdb59e62d@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBAF886F2894BC06C332166D8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub UEFI memory allocation patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 03 Apr 2010 21:00:15 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBAF886F2894BC06C332166D8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bernon wrote:
> Actually, I've read the answer you made to someone who had the same
> memory issue as I had, and I tried the newreloc branch, but it doesn't
> even build when targeting efi platform. The "loader/i386/efi/linux.c"
> file is missing in this branch.
>
>  =20
It was a mismerge. I've fixed it. Recently I was working on making this
branch mergeable into experimental and for this it needed some
restructure. I recommend trying r2130 of newreloc
> I will look for explanation  about this part of code, in the mailing
> list archives, however, as i said, the fix works fine for me.
Even if it does it needs a special support from kernel and doesn't allow
to handle e.g. FreeBSD so when it will be mergeable (probably next week)
your fix will be obsolete
>  The only
> error i have noticed, occurs on shutdown, and also occurs when i boot
> using elilo.
>
> Regards,
> R=C3=A9mi Bernon
>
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



--------------enigBAF886F2894BC06C332166D8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAku3rFUACgkQNak7dOguQgljDwD/Rqb9EEjrIA2QE9ZsMdBd2mFn
eonkkTwTWSmw2ge9Mw0A/0turTmK14FrUD/N63g+3B8/NwSGuNnAzm1dgasUIBbL
=7VZM
-----END PGP SIGNATURE-----

--------------enigBAF886F2894BC06C332166D8--


