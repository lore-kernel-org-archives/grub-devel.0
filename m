Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aa2EW-0001e8-PI
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2016 09:22:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53509)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aa2ET-0001cn-Ty
	for grub-devel@gnu.org; Sun, 28 Feb 2016 09:22:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aa2EQ-0004Ps-G7
	for grub-devel@gnu.org; Sun, 28 Feb 2016 09:22:01 -0500
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:35628)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aa2EQ-0004Pb-8D
	for grub-devel@gnu.org; Sun, 28 Feb 2016 09:21:58 -0500
Received: by mail-wm0-x229.google.com with SMTP id l68so29489757wml.0
	for <grub-devel@gnu.org>; Sun, 28 Feb 2016 06:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:from:subject:message-id:date:user-agent:mime-version;
	bh=z38Su7dp34PPVPGzv6IuvlXqRudeq1AkfiMZ5vY1i0Y=;
	b=lq5iJLkey7dev9+2vfVhP/7b7Dii3j8GorEa/toTOtGFX6te4rYj64eE0pPXI9J+gf
	y+NnSxBsS62LnbIm/fgbSW+kVaMG54MQ0a8uN525h6ECtiAZjgEEaCTQpXw3cZBdAM3r
	ubKGoRe6eKcAW/XbT/rFFs+3dicKzaX9njZVVJKygtqW49UdRr1UyhCEQL3cvSZN5rln
	FyLx1FWyG+R4TmQ+ZLbeEGls8R4PCssqOEcWIPp9hK6kjt9VMpzHiWwfD3hajupdm4P1
	X1Qzx+iQNtm3l9DdCuCmkkBPt8k+XkoflEJ7E+eZvRZ5+T3vuyS9nGxD7rvEY0twMalK
	8+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version;
	bh=z38Su7dp34PPVPGzv6IuvlXqRudeq1AkfiMZ5vY1i0Y=;
	b=mFLL+AXt2jRQw4jmk5qkAPxzdut+8iCCLR197EMo6JW/NMkmcH89PvM7VetbfmIiyZ
	DcWbmiUsNPKhsN8oFaHSuIerLxEu6DSmjdxQKpQBeuMfxgXIKck0mHInXJg4J8XR/WmO
	dIBktzlHz5KHzc5QSFRr6a2KwPzZ7vddLHUGtHKEHi4kpsY0DhmF1B+yBGidNx08iuYz
	IfTQ1RKPOCe0i7DS6PoHxgZ5wjnWtrAaEhXbUsE/9avBHS9ofXv5/12bicLCGWCJOfQQ
	k3hCzXJxgoHp4CtkONSUZwOKREXu0VfY4KAfpSDHoELbTZq70C34rLNFs5XrBE4hErp6
	CXBg==
X-Gm-Message-State: AD7BkJJvNJFtaOrxiPgVy0r0MwRhNI82YPRKzAjof9v2rdof0h74rN1zZaFvRSZSn3J0WQ==
X-Received: by 10.194.122.138 with SMTP id ls10mr10298612wjb.51.1456669317547; 
	Sun, 28 Feb 2016 06:21:57 -0800 (PST)
Received: from ?IPv6:2a02:120b:2c41:63f0:a2a8:cdff:fe64:b3b5?
	([2a02:120b:2c41:63f0:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	k124sm11711534wmb.11.2016.02.28.06.21.56 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 28 Feb 2016 06:21:56 -0800 (PST)
To: The development of GRUB 2 <grub-devel@gnu.org>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Subject: 2.02~beta3 release
Message-ID: <56D30278.1090204@gmail.com>
Date: Sun, 28 Feb 2016 15:21:44 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.6.0
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="MjjW3fwVr1RoflDB0JGXRWkF1FTocV2Wg"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Sun, 28 Feb 2016 14:22:03 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--MjjW3fwVr1RoflDB0JGXRWkF1FTocV2Wg
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I've just released 2.02~beta3. The goal of this release is
to chase bugs so that we can move to 2.02 release. So from now on if you
think that your patch should be included in 2.02 rather than in 2.03,
please add [2.02] to the beginning of your email subject

The tarball is available at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig

Signed with following fingerprint:
 E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209

It's also available as a signed tag grub-2.02-beta3 in official git
repository.

If you don't have xz support alternatively you may consider files
http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
and signature at
http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig





--MjjW3fwVr1RoflDB0JGXRWkF1FTocV2Wg
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlbTAngACgkQmBXlbbo5nOsRHgEAkMH7wqHWw9v+5GhLS9KERlfh
Wddb0sZpiVQ0gH2tsvkBAKZ3A/AvZE1cFxKgy/NYAKZ/dZAuygx/kc+L1JxT75XF
=V150
-----END PGP SIGNATURE-----

--MjjW3fwVr1RoflDB0JGXRWkF1FTocV2Wg--

