Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nimmb-0006C9-Aa
	for mharc-grub-devel@gnu.org; Sat, 20 Feb 2010 05:41:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NimmY-0006BC-6Q
	for grub-devel@gnu.org; Sat, 20 Feb 2010 05:41:54 -0500
Received: from [140.186.70.92] (port=39117 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NimmX-0006Ao-0N
	for grub-devel@gnu.org; Sat, 20 Feb 2010 05:41:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NimmW-0005Xk-Od
	for grub-devel@gnu.org; Sat, 20 Feb 2010 05:41:53 -0500
Received: from mail-ew0-f228.google.com ([209.85.219.228]:64436)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NimmW-0005Xe-IY
	for grub-devel@gnu.org; Sat, 20 Feb 2010 05:41:52 -0500
Received: by ewy28 with SMTP id 28so940824ewy.8
	for <grub-devel@gnu.org>; Sat, 20 Feb 2010 02:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=swOOYqOr2764zwxYmcM4BJtCh+64EM07yqQJiGx1IYM=;
	b=iE9jar7xfjupzL7fCtyQL6fh6y44NLrzaiBl1Uj5KT9hgnHPiAZG0bYy4FitpdVWIb
	UdpdAr8PC9sJaW9stZgtBCWvF9yw46LOsRyany1GBIXsBHhX/BedYKp48K00DSiQ3ME+
	LF3xubfayx8QwJfxyY1aN9C94sN6emIuxUaBQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=oTda3HHr5mm/9ZL5iOFRJQSawtOuD5QrR/FPZSVjPXaPgY9H014BqDFVjjfqMHH2ng
	WG5kfYIkqO529sCCPv7j40FkQRZFx14K5KjyQS+xTs8zomBydxMySFcjxI2I9c6BG2Pp
	2co+cub3AH1twE2L4TEaE9tOx1Xl8URWRV1bs=
Received: by 10.213.1.214 with SMTP id 22mr1862828ebg.16.1266662510926;
	Sat, 20 Feb 2010 02:41:50 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.151.15])
	by mx.google.com with ESMTPS id 16sm698592ewy.2.2010.02.20.02.41.48
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 20 Feb 2010 02:41:49 -0800 (PST)
Message-ID: <4B7FBC64.2000206@gmail.com>
Date: Sat, 20 Feb 2010 11:41:40 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <a5d587fb1002181120n1e0eac1ah59706b1b4bf01804@mail.gmail.com>
In-Reply-To: <a5d587fb1002181120n1e0eac1ah59706b1b4bf01804@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7BCDF4ED6058C1683B2055D5"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC,resend] framebuffer rotation patch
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
X-List-Received-Date: Sat, 20 Feb 2010 10:41:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7BCDF4ED6058C1683B2055D5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Michal Suchanek wrote:
> Hello,
>
> this is a framebuffer rotation patch rebased on top of current trunk.
> Between the trunk commits and the actual rotation there are a few
> fixes from my local branch most of which can be separated but the
> scroll fix conflicts with the rotation patch.
>
> This works for me (including terminal scrolling) in qemu and I
> compile-tested earlier version for efi as well. Only videotest and
> gfxterm was tested.
>
> Most of the suggestions I got in the previous discussion are
> incorporated in the new patch.
>  =20
You have included some unrelated changes in your patch like useless
grub-mkrescue.in change.
What is the reason for get_max_viewport function? Why not just transform
mode_info?
> The rotation constants are declared as enum but the enum type is not
> used because it would cause cyclic dependency between struct mode_info
> in video.h and the transform enum in fbtrant.h
>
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



--------------enig7BCDF4ED6058C1683B2055D5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkt/vGsACgkQNak7dOguQgnKXgD/fW45sKv2ngLVnPoLvq0Q/h/I
Sfnhvo+DxsVFZOjXIdUA/0EHZLTbwrAyjF4aasIo4rJ/NIG+DHkHNNkPwT4T10IA
=h9jb
-----END PGP SIGNATURE-----

--------------enig7BCDF4ED6058C1683B2055D5--


