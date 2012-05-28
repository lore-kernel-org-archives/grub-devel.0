Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SYx0M-00074M-Bh
	for mharc-grub-devel@gnu.org; Mon, 28 May 2012 06:16:50 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43361)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SYx0G-00073Q-Bi
	for grub-devel@gnu.org; Mon, 28 May 2012 06:16:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SYx0E-0004XF-Io
	for grub-devel@gnu.org; Mon, 28 May 2012 06:16:43 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:61941)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SYx0E-0004Wk-Aj
	for grub-devel@gnu.org; Mon, 28 May 2012 06:16:42 -0400
Received: by eaan1 with SMTP id n1so696933eaa.0
	for <grub-devel@gnu.org>; Mon, 28 May 2012 03:16:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=OtmWGELvZeKvjosct5/A6HKgdVGQ7UocV/eHaYKp6Cw=;
	b=FVLRZlkfAzKeUne6Y+ZVdO2MlQrSB/GHynDHu5Ef1EySMMeJX2Zy9aPQgkCkJclmsM
	bX9MZlD8bweBiASDu5rc0LVPRdHVytFN8bEZdBgwTs8PCEmqkhVmV+KSFhk5NsvW9KbV
	6Itte9YcJdQnacfknWCZL1ELHttjAuusodlZc2x19QEwofr7vw4c59LIKsb7GGP6n84O
	ChatLOLLYFm9IXiu3l7MEI1BiFNhKZHP+vJWD4LbMH5omcrwOwU2sXRNNLrfoDP/G1Fe
	0yK/p71pp6M4a/1Q0lemeSYpJXiC9A4qAKPzPcBo/z4xeXNMkKrggRseMKU9WQaV+CW9
	wT2g==
Received: by 10.14.39.8 with SMTP id c8mr1768727eeb.55.1338200199995;
	Mon, 28 May 2012 03:16:39 -0700 (PDT)
Received: from debian.x201.phnet (103-45.203-62.cust.bluewin.ch.
	[62.203.45.103])
	by mx.google.com with ESMTPS id g51sm35494194eea.14.2012.05.28.03.16.39
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 28 May 2012 03:16:39 -0700 (PDT)
Message-ID: <4FC35086.2030903@gmail.com>
Date: Mon, 28 May 2012 12:16:38 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.4) Gecko/20120510 Icedove/10.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Core image size with raid + lvm
References: <4FC2E806.1010802@ubuntu.com>
In-Reply-To: <4FC2E806.1010802@ubuntu.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCE090017FEAC971EC4495F05"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.215.169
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
X-List-Received-Date: Mon, 28 May 2012 10:16:48 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCE090017FEAC971EC4495F05
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.05.2012 04:50, Phillip Susi wrote:

> It appears that somewhere between Ubuntu 10.04 and 11.10, the size of t=
he grub2 core image when including raid and lvm modules grew slightly and=
 no longer fits in the old standard 62 sector embed area.  Is this a prob=
lem that should be fixed, or is this combination of small embed plus raid=
 and lvm considered unsupportable?
>=20

It's unsupportable. The image was small enough mainly because of
combination of sloppy coding and avoiding handling some legitimate cases
which resulted in bugs. You're welcome to try to decrease the size of
this configuration (there are few places where you can squeeze few
bytes) but it contradicts few other goal with this config, one of them
being speed of boot.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigCE090017FEAC971EC4495F05
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/DUIYACgkQNak7dOguQgm9vAD/TSw/Fdk+2rK0D1vuBvofK/LH
R+D8lDvj0KsLT1djDgkA/jSb+Y2F7nFtUZK3hM5ExXwF8Pgh2hKl2xeW/zqcz6jh
=7+9E
-----END PGP SIGNATURE-----

--------------enigCE090017FEAC971EC4495F05--

