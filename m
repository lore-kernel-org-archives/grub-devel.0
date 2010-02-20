Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NimOW-00089V-5q
	for mharc-grub-devel@gnu.org; Sat, 20 Feb 2010 05:17:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NimOT-00088Z-9B
	for grub-devel@gnu.org; Sat, 20 Feb 2010 05:17:01 -0500
Received: from [140.186.70.92] (port=43046 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NimOS-00087z-1I
	for grub-devel@gnu.org; Sat, 20 Feb 2010 05:17:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NimOR-0002lm-ML
	for grub-devel@gnu.org; Sat, 20 Feb 2010 05:17:00 -0500
Received: from mail-ew0-f228.google.com ([209.85.219.228]:57207)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NimOR-0002lZ-HW
	for grub-devel@gnu.org; Sat, 20 Feb 2010 05:16:59 -0500
Received: by ewy28 with SMTP id 28so930735ewy.8
	for <grub-devel@gnu.org>; Sat, 20 Feb 2010 02:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=bKfSdBEMEZMIDa2xQjQJxMK83URC10Nrsi3HzdOlYLE=;
	b=agw7b45CERjGflmvCZGg+lN0s/jiDi1lZLnJIR64YlahbqlEclfkSsH3RKzVhcgOuf
	85px2IGlbPOO3LLATH7etcIuR0Hruvv3yVa6Bfs+AqJTsLiXR1Qb7A17CspvfUWF0JSo
	x1HgUogN2d8I5Pdh996+6Pmv9ejg7nCcU60e0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=GFhumXXKIDJoZv/mUWGPWr+Z1wqg/xj5FXQz2CaHyOZazkg9GaHAttdOqBCY7+Z7ja
	M7n7rO0ksdv7Rwd0qB7x7BgZaNlNy5PfpIeGoaAvbKEiRYxIuMewGcGA3PnoJfYerncF
	mb2Ii9NXk8d6p2/6/U+iMkrJ4SLQQgG/mO5WE=
Received: by 10.213.100.226 with SMTP id z34mr1815934ebn.74.1266661017063;
	Sat, 20 Feb 2010 02:16:57 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.151.15])
	by mx.google.com with ESMTPS id 14sm686460ewy.3.2010.02.20.02.16.54
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 20 Feb 2010 02:16:54 -0800 (PST)
Message-ID: <4B7FB68F.9060508@gmail.com>
Date: Sat, 20 Feb 2010 11:16:47 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <a5d587fb1002140426s4a33a70fn936686689608a5f6@mail.gmail.com>
	<a5d587fb1002161525lfc54576wff83e58614028ed5@mail.gmail.com>
	<a5d587fb1002161546x51d54ebeg5dfe82c6a49672c8@mail.gmail.com>
In-Reply-To: <a5d587fb1002161546x51d54ebeg5dfe82c6a49672c8@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5427A72D2B0CC884D9B25724"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [patch] scrolling bug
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
X-List-Received-Date: Sat, 20 Feb 2010 10:17:01 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5427A72D2B0CC884D9B25724
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Michal Suchanek wrote:
> Apparently it is the case.
>
> Please test/apply.
>  =20
Thanks for debugging. However your patch uselessly falls back to slower
version. I fixed the bug.
> Thanks
>
> Michal
>  =20
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig5427A72D2B0CC884D9B25724
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkt/tpQACgkQNak7dOguQgnjvQD+JZ5nL/cTZR8UXmcUD2KbYSTA
P9V/QmuiYRLZNKdm7dYA/2DDSnS8q4a4Qw6xJPhWt26pJRHFMgl/L/PdhnNekBYX
=IwEn
-----END PGP SIGNATURE-----

--------------enig5427A72D2B0CC884D9B25724--


