Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OzbJJ-00024l-O3
	for mharc-grub-devel@gnu.org; Sat, 25 Sep 2010 16:25:29 -0400
Received: from [140.186.70.92] (port=37854 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OzbJG-00023V-Lg
	for grub-devel@gnu.org; Sat, 25 Sep 2010 16:25:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OzbJF-0003Ec-MV
	for grub-devel@gnu.org; Sat, 25 Sep 2010 16:25:26 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:41080)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OzbJF-0003ER-Hv
	for grub-devel@gnu.org; Sat, 25 Sep 2010 16:25:25 -0400
Received: by bwz10 with SMTP id 10so3526490bwz.0
	for <grub-devel@gnu.org>; Sat, 25 Sep 2010 13:25:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=fLIDfGq0W7Pl0UkwY53Uads7Ho8HSIGRwtmGmzXjEMc=;
	b=K6FCg2rGsEgiXHSRoaLwJ+hEGQ8lA/kk2dv1GkOks2vu1mY0wsi2VHyAQ/Hv6lf4JO
	0cf2OCdYcyLxwxIhmLcno833vSUVmssBjMyIt+KxQmTF9+yaSBh9ZX1/p/csdVViQiEG
	8sY4pWqoRPiGSSue2GLUjCVD9PdLgV4JVMORs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=RWJ/k4RocC+UH+GfHf6kgxTvj+v6Ut8hiwn3Ag+gfp2SUInQeGeaDzsbjpgs5kcjYJ
	j81Ad/ZeFN4+3HjEZF+8YTMxU2P+s3rqjekbc34fHAkcbvzQ2bl1n30BIj1CuOaeT6mB
	9um57UmX/5ER7WKMKv/p3WPjAu9scgufK+Bk0=
Received: by 10.204.50.194 with SMTP id a2mr3361273bkg.183.1285446324399;
	Sat, 25 Sep 2010 13:25:24 -0700 (PDT)
Received: from debian.bg45.phnet (165-133.203-62.cust.bluewin.ch
	[62.203.133.165])
	by mx.google.com with ESMTPS id 11sm2779405bkj.23.2010.09.25.13.25.22
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 25 Sep 2010 13:25:23 -0700 (PDT)
Message-ID: <4C9E5AA3.4030109@gmail.com>
Date: Sat, 25 Sep 2010 22:25:07 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8538F07F7FBCC59464339B53"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [RFT] Reed-Solomon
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
X-List-Received-Date: Sat, 25 Sep 2010 20:25:27 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8538F07F7FBCC59464339B53
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I've just finished Reed-Solomon and pushedit to
branches/solomon. About 8 sectors (including MBR) aren't protected by
Reed-Solomon. Obviously it can be improved but that would be for post-1.9=
9

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig8538F07F7FBCC59464339B53
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyeWrEACgkQNak7dOguQgnFwwD8Cs1V02WFjzPOo/rmu1G6uKYM
MTvAtELwKGMgpgnryukA/06Mf8pyM3BoLg+sylS5Do1z7tBDRPyX/wJoUaSZj5L9
=icAp
-----END PGP SIGNATURE-----

--------------enig8538F07F7FBCC59464339B53--

