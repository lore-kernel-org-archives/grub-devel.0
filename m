Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P9PbK-0002Y8-2S
	for mharc-grub-devel@gnu.org; Fri, 22 Oct 2010 17:56:38 -0400
Received: from [140.186.70.92] (port=40494 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P9PbG-0002Xl-6G
	for grub-devel@gnu.org; Fri, 22 Oct 2010 17:56:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P9PbF-0000WO-5r
	for grub-devel@gnu.org; Fri, 22 Oct 2010 17:56:34 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:42206)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1P9PbF-0000WG-0M
	for grub-devel@gnu.org; Fri, 22 Oct 2010 17:56:33 -0400
Received: by bwz16 with SMTP id 16so1776926bwz.0
	for <grub-devel@gnu.org>; Fri, 22 Oct 2010 14:56:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=rz5dDcxEyoufknliLr6Cm/MVjCK13rSoS2r5RowdA1g=;
	b=TmhTlWMOxRznT/XvyNzinhg1PJ6P2XcRum1VGM9kUJ3nMINBGgphl3SSJLclOQVuua
	m3HN+uKb/84iLglOVcCVCaILbkCfR/rs9tgufNOveScwiChAk4WZvf5IWN0tHYHGtckQ
	PfWmaOyhUEWf3S5STZdluHmA7GPUN+RCIM8mY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=BVcrL39hkaVqPhoSJsxqB/z9MHFL8rQ2iekD2wmo+CvA4iQyy47i5s0tSCq2mAkgtD
	QVGTKhqXVLMWp3XbXoUNSysNxl2MECGEjO94NgYxN2cgTq3VOSwitP/Sn7KO7k6ClUXt
	F0hfwaEmR5IHBo/+Jo7Cwfhqv6r185wXENvl8=
Received: by 10.204.42.4 with SMTP id q4mr2720967bke.47.1287784590084;
	Fri, 22 Oct 2010 14:56:30 -0700 (PDT)
Received: from debian.bg45.phnet (gprs09.swisscom-mobile.ch [193.247.250.9])
	by mx.google.com with ESMTPS id t10sm2480781bkj.4.2010.10.22.14.56.26
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 22 Oct 2010 14:56:28 -0700 (PDT)
Message-ID: <4CC2087E.2070602@gmail.com>
Date: Fri, 22 Oct 2010 23:56:14 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.12) Gecko/20100917 Icedove/3.0.8
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4C9B3BD0.3060108@gmail.com>
	<20100924101858.GG21862@riva.ucam.org>	<4C9C7F53.8070409@gmail.com>
	<AANLkTi=gStm3yw=TeRsOkLk9okVMQNA63dKsei1_XDYG@mail.gmail.com>
In-Reply-To: <AANLkTi=gStm3yw=TeRsOkLk9okVMQNA63dKsei1_XDYG@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5A0605BCE1FA7C59B344F1C6"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix getline name clash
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
X-List-Received-Date: Fri, 22 Oct 2010 21:56:35 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5A0605BCE1FA7C59B344F1C6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10/19/2010 11:17 AM, BVK Chaitanya wrote:
> How about the attached patch?
>
> It introduces new library libemu.a (in addition to libgrub.a) with
> sources that need gnulib headers.  IMO correct thing to do is, fixing
> stdio.in.h to make getline a function instead of a macro, if everybody
> agrees, I will raise a bug report to gnulib project?
>
>  =20
I agree with the patch and the need of forwarding this. My only problem
is that naming it libemu makes it a misnomer. Can you think of a better
name?
>
>
> bvk.chaitanya
>  =20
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



--------------enig5A0605BCE1FA7C59B344F1C6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkzCCH4ACgkQNak7dOguQgkjOAD/SSPXSUV4ISfpqBQ9iU2U5uXa
4u5ncDZoNuMqRqlDP5MA/jOqz9GhxAafk51rhlxjq0qjBlSy8yr88qoC1xvgSVuZ
=VMrJ
-----END PGP SIGNATURE-----

--------------enig5A0605BCE1FA7C59B344F1C6--

