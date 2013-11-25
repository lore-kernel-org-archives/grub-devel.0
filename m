Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vku8K-0004Fc-8q
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 06:15:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45227)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vku8A-00048V-5U
	for grub-devel@gnu.org; Mon, 25 Nov 2013 06:15:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vku7x-0006fQ-PL
	for grub-devel@gnu.org; Mon, 25 Nov 2013 06:15:06 -0500
Received: from mail-bk0-x22a.google.com ([2a00:1450:4008:c01::22a]:39593)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vku7x-0006et-IL
	for grub-devel@gnu.org; Mon, 25 Nov 2013 06:14:53 -0500
Received: by mail-bk0-f42.google.com with SMTP id w11so1934883bkz.29
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 03:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=zO/RD/yZu++AnorQ1o54BOmtHmSbYjCbCl8IEuIV09w=;
	b=S7vqvcH5CLSdRj7vvBEgbEAAgsOqwppEQdtsf2guVF3kJQsK6duT5o8/A41ymZFvZ/
	EzT8raC84LfHs5EvpHczctKfC42UDDOEfMMMt+n6Ygv4yFTML6NdoOtUPOD/zPhLGUt7
	d6vMB/+9r4tb5AYl2i02SjiK58Jt74kDjROZQqoqcrBtcblgHjvj6dD6H+7P98va2IJ1
	bxg85dtSa70Gr8Ya888YUdUh2EJAMC7Y3pdqdIdKO+W58t/pfD2GA+VDiSE5Q0QZQPWw
	fxjZCfZ8wFjnv6O4iqShI5Lm6ZSGdCUne7p5co0feXlw7rsETLihFFq/z2Dp9amvQKIw
	uKHw==
X-Received: by 10.204.99.72 with SMTP id t8mr736575bkn.68.1385378091946;
	Mon, 25 Nov 2013 03:14:51 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	no2sm45827849bkb.15.2013.11.25.03.14.50 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 25 Nov 2013 03:14:51 -0800 (PST)
Message-ID: <5293312B.9050903@gmail.com>
Date: Mon, 25 Nov 2013 12:14:51 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTsksxNk2Rz5EKHuDH3vZK1GT=WibQPjrc8GV-Anc2pu_h4g@mail.gmail.com>
	<20131124190855.1ffc1147@opensuse.site>
	<CAPSTskuwTB0+V31Oopbhu0wbsTOyBMZF__G1dLjV82XzYEiJWw@mail.gmail.com>
In-Reply-To: <CAPSTskuwTB0+V31Oopbhu0wbsTOyBMZF__G1dLjV82XzYEiJWw@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2LFOKLVWKNEGPHFBRDUNR"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4008:c01::22a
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
X-List-Received-Date: Mon, 25 Nov 2013 11:15:14 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2LFOKLVWKNEGPHFBRDUNR
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.11.2013 12:08, Beeblebrox wrote:
> * At boot time, grub menu comes up, and starts to boot normally into
> the ZFS pool. However boot stops at mounting root because "no such
> file system", and BTX (the FreeBSD loader) is very unresponsive.
What do you mean by BTX? The standard GRUB entries for FReeBSD
circumvent BTX altogether.


------enig2LFOKLVWKNEGPHFBRDUNR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKTMSsACgkQmBXlbbo5nOvTegD+Kjw19Y3F185F2g2Nck2Uj+Kl
azBoswWoMvjG0qAetksBAIp0pkACw4jrjfiqOo6Xj5x4Cyxl8nfVfh/hlBnh/7r+
=0Bbg
-----END PGP SIGNATURE-----

------enig2LFOKLVWKNEGPHFBRDUNR--

