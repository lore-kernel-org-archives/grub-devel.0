Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O6DFc-0001bC-LY
	for mharc-grub-devel@gnu.org; Sun, 25 Apr 2010 21:36:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O6DFb-0001b7-19
	for grub-devel@gnu.org; Sun, 25 Apr 2010 21:36:43 -0400
Received: from [140.186.70.92] (port=48284 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O6DFY-0001az-QS
	for grub-devel@gnu.org; Sun, 25 Apr 2010 21:36:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O6DFX-0005d3-HL
	for grub-devel@gnu.org; Sun, 25 Apr 2010 21:36:40 -0400
Received: from mail-ew0-f214.google.com ([209.85.219.214]:58138)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O6DFX-0005cu-Bn
	for grub-devel@gnu.org; Sun, 25 Apr 2010 21:36:39 -0400
Received: by ewy6 with SMTP id 6so3973473ewy.32
	for <grub-devel@gnu.org>; Sun, 25 Apr 2010 18:36:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=ILhctRLPL3WQsJEBuQd7kWxr2POreRbOtoZOjx76dsA=;
	b=sCcWnZCfI9oR+u0FMYLpe1s3h46y5o621egt3k4LdPqP88pLvhGZIqvI5dwy0OjsDn
	DveTHgvBkLMHlZupRy4vDPPQ1/yDx5CL8fLVtY6zDG7gzjH0NIj61kbDa4qONTlJKf2v
	NSxOJgYAsdKCGiA/Lq7hAhE2XxKQzSeAc8U2k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=uZ3O3UR+Czri2BpV9FBoOiGcfdQ2iyzKK6BTP1OMx1QbqI9224moU9JncZDr/KYvjf
	mtGSy3tG0//FKLGAV2c/RhhlkT0GhQFhMGGNznuvf9kHYjIBA1CelddzUpNMNyNjygH3
	/UpGTkFakB9oqJFwVMKoP1z3qNK9nWer+inUw=
Received: by 10.213.58.140 with SMTP id g12mr1822847ebh.52.1272245797544;
	Sun, 25 Apr 2010 18:36:37 -0700 (PDT)
Received: from debian.bg45.phnet (gprs19.swisscom-mobile.ch [193.247.250.19])
	by mx.google.com with ESMTPS id 13sm1776307ewy.13.2010.04.25.18.36.33
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 25 Apr 2010 18:36:36 -0700 (PDT)
Message-ID: <4BD4EE1B.4050905@gmail.com>
Date: Mon, 26 Apr 2010 03:36:27 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BCB3CD6.8030900@t-online.de>
In-Reply-To: <4BCB3CD6.8030900@t-online.de>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0F9A8FA2438F02957D09B41C"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Remove grub_get_prefix()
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
X-List-Received-Date: Mon, 26 Apr 2010 01:36:43 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0F9A8FA2438F02957D09B41C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Applied
Christian Franke wrote:
> This patch removes grub_get_prefix() and replaces the two remaining
> calls with make_system_path_relative_to_its_root().
> Already discussed in thread "[PATCH] Fix Cygwin path handling".
>
> Change in util/grub-emu.c was tested, but not the change in
> util/sparc64/ieee1275/grub-setup.c.
>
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



--------------enig0F9A8FA2438F02957D09B41C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvU7iAACgkQNak7dOguQglpOwD7BG9EwXaBkLp4/QqT+NQBjxbJ
zzc3yA4MboQpaPeenREA/0eqOJVl96qwBDHwvxThmJoWuGbtjEBsOJznnSjl/OsC
=Z5bV
-----END PGP SIGNATURE-----

--------------enig0F9A8FA2438F02957D09B41C--


