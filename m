Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEPkM-0007kS-81
	for mharc-grub-devel@gnu.org; Tue, 18 May 2010 12:34:22 -0400
Received: from [140.186.70.92] (port=35778 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEPkK-0007kN-F4
	for grub-devel@gnu.org; Tue, 18 May 2010 12:34:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OEPkJ-0007MS-74
	for grub-devel@gnu.org; Tue, 18 May 2010 12:34:20 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:44040)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OEPkJ-0007ML-1A
	for grub-devel@gnu.org; Tue, 18 May 2010 12:34:19 -0400
Received: by ewy8 with SMTP id 8so1759697ewy.8
	for <grub-devel@gnu.org>; Tue, 18 May 2010 09:34:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=qnYb5B9YByUPqc/LYAM2gBI2AuSBAaMzgOK88oFrWLw=;
	b=WDK8jHtbuLNbYA5YrG3swokQvhUKzK6A2ccLmOAKhzzolzYHjlkQ0it7GNUX3HeyZf
	W8gQ/r+uN8PF83VYDxHyRvt/YoDcLeda6p7ZBagH4J63Ki67kZaqbh2b+HZ3ZiNJtQTo
	TnoWhanbXGcYYXfd8QGvewsi2p2kQ1ZB482+0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=mw7BrA5kCyVA8QLI5RuKS9h1IXgP2Etjjs9F94Uc95qt697UKe4WxqhqhFfIhcJTff
	CZNm4nycYKVmTbOm+X7ZdtVONnve3gTUKFuPsLFyoCGZx0sroWqElU1XBIR74XeIX6Kw
	C9mCaTwJrvNJMwztfhn/Z+ibCTWZhdB0vtWOk=
Received: by 10.213.66.5 with SMTP id l5mr3224275ebi.71.1274200458019;
	Tue, 18 May 2010 09:34:18 -0700 (PDT)
Received: from debian.bg45.phnet (gprs31.swisscom-mobile.ch [193.247.250.31])
	by mx.google.com with ESMTPS id 15sm3141810ewy.0.2010.05.18.09.34.16
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 18 May 2010 09:34:17 -0700 (PDT)
Message-ID: <4BF2C17E.1070408@gmail.com>
Date: Tue, 18 May 2010 18:34:06 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100518161343.GB7759@martini.nu>
In-Reply-To: <20100518161343.GB7759@martini.nu>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB7BAA53891026946B0297D3F"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2, pxe, and default boot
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
X-List-Received-Date: Tue, 18 May 2010 16:34:21 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB7BAA53891026946B0297D3F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Mahlon E. Smith wrote:
>     sh:grub> ls -lh
>     Device hd0: Filesystem type pxefs    <---- uh oh
>  =20
Upgrade

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigB7BAA53891026946B0297D3F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvywYQACgkQNak7dOguQglnhwEAv0TQVy7smb69QhzhdjgSWYFc
RkG+G273fTTosU1WWAsA/3A4X+cCIMva+jJ1xTevJuygFQB7/+GmNkb4TKGb6fa9
=O9TJ
-----END PGP SIGNATURE-----

--------------enigB7BAA53891026946B0297D3F--

