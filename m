Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMbXX-0004lu-4M
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2012 04:56:03 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60141)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMbXQ-0004lH-Bj
	for grub-devel@gnu.org; Tue, 24 Apr 2012 04:56:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMbXO-00024o-Jw
	for grub-devel@gnu.org; Tue, 24 Apr 2012 04:55:55 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:46824)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMbXO-00023q-AR
	for grub-devel@gnu.org; Tue, 24 Apr 2012 04:55:54 -0400
Received: by wgbdr1 with SMTP id dr1so342018wgb.30
	for <grub-devel@gnu.org>; Tue, 24 Apr 2012 01:55:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=Vdng/CcVYsOomtmSCy2VEHg/91V8OzRHryS5rDDNd3Q=;
	b=TsJvD5c8xEPWEcDk4v5KmFQSPY05gmJoen6Mkh8Zza7DOhgk9jTWfoyetH0Yx1l8lC
	D1A/jXSnNxDCcILoy5LPih+oJk4dP4gwBIEx1+ctiDsiKzPhkjAWLe+bz/QdzRsWuztk
	4hnHhIBu7G+VxJx2t5hP0pwqz88jHOnZCnONFMZhoLnE2H8CsLONCX/oe1GtJ7bx5Ohh
	CNeJH/qGitImSOP2dVE9IOzGrU/nuAmoKxXaXvivCVd5m1Gdq4gvZ1O7JFVQ+V/xVNTo
	wuJBb6OnX4T8fh2UoSwOUtFzpKOmi4Z24vBlNhmJ4vYrc09dVrOG7kkOOaIQ42llf4tv
	34jQ==
Received: by 10.216.137.232 with SMTP id y82mr10580661wei.82.1335257751119;
	Tue, 24 Apr 2012 01:55:51 -0700 (PDT)
Received: from debian.x201.phnet (39-234.197-178.cust.bluewin.ch.
	[178.197.234.39])
	by mx.google.com with ESMTPS id fn2sm44796780wib.0.2012.04.24.01.55.48
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 24 Apr 2012 01:55:49 -0700 (PDT)
Message-ID: <4F966A79.8050700@gmail.com>
Date: Tue, 24 Apr 2012 10:55:21 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH,HURD] Fix grub-probe with userland partition support
References: <20120422182439.GE4755@type.famille.thibault.fr>
	<4F951839.4070309@gmail.com>
	<20120423094030.GB4755@type.famille.thibault.fr>
	<4F9532B5.9050701@gmail.com>
	<20120423110627.GL4755@type.famille.thibault.fr>
	<4F953A3B.3000708@gmail.com>
	<20120423212606.GV4755@type.famille.thibault.fr>
	<20120423233423.GC4755@type.famille.thibault.fr>
In-Reply-To: <20120423233423.GC4755@type.famille.thibault.fr>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig81072A78A5247AEDAA0E61F3"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Tue, 24 Apr 2012 08:56:02 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig81072A78A5247AEDAA0E61F3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 24.04.2012 01:34, Samuel Thibault wrote:
> +	  if (errno =3D=3D ENOENT && part >=3D 5)
> +	    {
This introduces an assumption that if part >=3D5 is missing then there ar=
e
no additional partitions. While this is true for msdos, it's false for
GPT, where such config is common after deleting a partition. Moreover,
APM (apple) partitions often start at 8.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig81072A78A5247AEDAA0E61F3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+Wao8ACgkQNak7dOguQgkmTQEAweJUozc3Y5AHTPukdb5V36Fl
v1Ax1Mx/Bi8HqiX9aVsA/jT4/6ao5hleVHMkvmHgAM2sWB4gEMkw8dLi/DWi019h
=2W/g
-----END PGP SIGNATURE-----

--------------enig81072A78A5247AEDAA0E61F3--

