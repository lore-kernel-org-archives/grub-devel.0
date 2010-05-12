Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OCOzM-0004TA-Tz
	for mharc-grub-devel@gnu.org; Wed, 12 May 2010 23:21:32 -0400
Received: from [140.186.70.92] (port=43789 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OCOz8-0002FF-Tn
	for grub-devel@gnu.org; Wed, 12 May 2010 23:21:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OCLQb-0005jh-Hi
	for grub-devel@gnu.org; Wed, 12 May 2010 19:33:26 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:18931)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OCLQb-0005jP-Cq
	for grub-devel@gnu.org; Wed, 12 May 2010 19:33:25 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1993037fge.12
	for <grub-devel@gnu.org>; Wed, 12 May 2010 16:33:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:x-enigmail-version
	:content-type; bh=o9jlD3LgIGuoVIH84834fUvZl48x21h/5vfe0KcupDc=;
	b=r3dP5uZ31PhGDe9+taUgqI1MJZ6mnD7/sFUwkYoTu60Nn2znM13vsxZi5mP7+ywlUd
	TbXABkM1ym85FiY4CGCWvU2cE00OS4HcdJIaSTamQk6bDiiVsdb9MZd14JlXmlSD185T
	ykjHHfAwt9e6U+0PfsYlJWD0FpEsvl7sZL3Zc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:x-enigmail-version:content-type;
	b=odR6VOE5KOfMBiyDDekQWwoSaNfh80rj/xa2DJ9CnUtoSUwDuCyKlBeG7JZ3xFyfR9
	zSkh1Ndjn0F/OwCc4QWDPnuliEC7AMReH45xV26OVmMQIkFs/FWLo5/yahHq/4ogKUoo
	OpM8dqhrhTehS7qXR+fcF5409rQlbPQSgBrzQ=
Received: by 10.87.63.1 with SMTP id q1mr15424948fgk.38.1273707202304;
	Wed, 12 May 2010 16:33:22 -0700 (PDT)
Received: from debian.bg45.phnet (gprs53.swisscom-mobile.ch [193.247.250.53])
	by mx.google.com with ESMTPS id d4sm4095815fga.5.2010.05.12.16.33.19
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 12 May 2010 16:33:21 -0700 (PDT)
Message-ID: <4BEB3AB8.4010408@gmail.com>
Date: Thu, 13 May 2010 01:33:12 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: Colin D Bennett <colin@gibibit.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD99832E11068B4D8D9CB87F9"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Theme format documentation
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
X-List-Received-Date: Thu, 13 May 2010 03:21:30 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD99832E11068B4D8D9CB87F9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, Collin. I would like to incorporate theme format manual into
grub.texi. I would like to take http://grub.gibibit.com/Theme_format as
a base and adjust it. Did you write it yourself. Can we assume that it's
under your contributor agreement? Was it written in html or converted to
it from another format? If later may I have the original?
Thanks

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD99832E11068B4D8D9CB87F9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvrOr4ACgkQNak7dOguQgl6DQD9HWa4JOQgdzicMj9KUfNsu5ye
Cx3apu0bt1yIxo3iwd8A/iA46VeC/UiSSPXVgDdcOOmamXQuVmbUHo+WIiWSV6ea
=SlhN
-----END PGP SIGNATURE-----

--------------enigD99832E11068B4D8D9CB87F9--

