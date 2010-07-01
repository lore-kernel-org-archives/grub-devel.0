Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OUQlP-0002eS-Id
	for mharc-grub-devel@gnu.org; Thu, 01 Jul 2010 16:53:39 -0400
Received: from [140.186.70.92] (port=37791 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OUQlI-0002eJ-IC
	for grub-devel@gnu.org; Thu, 01 Jul 2010 16:53:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OUQl0-0003Xx-HQ
	for grub-devel@gnu.org; Thu, 01 Jul 2010 16:53:32 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:41063)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OUQl0-0003Xp-Bq
	for grub-devel@gnu.org; Thu, 01 Jul 2010 16:53:14 -0400
Received: by fxm17 with SMTP id 17so1974864fxm.0
	for <grub-devel@gnu.org>; Thu, 01 Jul 2010 13:53:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=9se5C24lzDj8FPP48wp62+lUASWMQ+U4Bs+HTNY3fXk=;
	b=A1rrP+SPxALsJZTderlTSsBh8megFOPu1QLPs8yls/qjQr9MNFL7PBmABVBl1zGWn6
	WKEW2AGnu5t+0iH2mjNMO0+6gsov3nGydkd4Fkpp88zgUrNOszSJgK/WgiHIP2TnMnXz
	Y9J0E/P1dQ2Hphw4QTbYJgOcOt9Io89tqZsIM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=w+mBzvdcSE+Mg81HQSctBrfHffZKs0RK3AbWaEoEYASktpo/yQx1an3zNnKa8vqT0S
	UvXnbYImz8WnOjAt2YdBjBg5UMn6RpJPpn5/qxTgEqNkOqkhVrjnGQdrc6MDAzzPoYJq
	qNSebALlrrs1/LLqf8/wQncZLr2mCeKytqo7s=
Received: by 10.204.139.218 with SMTP id f26mr7889510bku.180.1278017593077;
	Thu, 01 Jul 2010 13:53:13 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.28.146])
	by mx.google.com with ESMTPS id
	br11sm13983934bkb.19.2010.07.01.13.53.09
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 01 Jul 2010 13:53:10 -0700 (PDT)
Message-ID: <4C2D0015.5070603@gmail.com>
Date: Thu, 01 Jul 2010 22:52:37 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4C1AAAC9.4060907@gmail.com>
In-Reply-To: <4C1AAAC9.4060907@gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5255F4C2A3E36DADD93B5043"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Patch] Do not embed with multiple partmaps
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
X-List-Received-Date: Thu, 01 Jul 2010 20:53:38 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5255F4C2A3E36DADD93B5043
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/18/2010 01:07 AM, Gr=C3=A9goire Sutre wrote:
> Hi,
>
> As a (temporary) solution to the problem of embedding with multiple
> top-level partmaps, the attached patch simply disables embedding when
> there are multiple partmaps (i.e. apply the same behavior as when there=

> is no partmap).
>
> This prevents grub-setup from overwriting e.g. a BSD label if it finds
> an msdos label first.
>
> The only drawback I see is that grub-setup may complain about an old
> obsolete disklabel, but in that case the user simply has to destroy the=

> obsolete label, and IMHO this is more acceptable than potentially
> destroying valuable data.
>
Go ahead. Just replace "BAD IDEA" with "not supported yet"
> Gr=C3=A9goire
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig5255F4C2A3E36DADD93B5043
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwtABUACgkQNak7dOguQgkM8wD/VKwPatRsc113eb+LSHaxw+ui
4Fg/f18/2Uz0QpM4MvEBAJt1L7izPEKp/br3/DeAPXMgAhy4gkFt+SkJ8SYxDD1E
=2T/1
-----END PGP SIGNATURE-----

--------------enig5255F4C2A3E36DADD93B5043--

