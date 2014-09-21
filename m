Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XVl2D-0003EG-Mx
	for mharc-grub-devel@gnu.org; Sun, 21 Sep 2014 13:34:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50499)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XVl2B-0003Ao-9B
	for grub-devel@gnu.org; Sun, 21 Sep 2014 13:34:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XVl2A-0007iB-IJ
	for grub-devel@gnu.org; Sun, 21 Sep 2014 13:34:51 -0400
Received: from mail-we0-x235.google.com ([2a00:1450:400c:c03::235]:58206)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XVl2A-0007gx-AP
	for grub-devel@gnu.org; Sun, 21 Sep 2014 13:34:50 -0400
Received: by mail-we0-f181.google.com with SMTP id q59so1813510wes.26
	for <grub-devel@gnu.org>; Sun, 21 Sep 2014 10:34:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=3ZczuC8PVC3+tYo8noNHP3Z0X3CnBiQkb6xJbobaAeI=;
	b=WhcFRBD1d3dp6ZUXosivkI+2f4OfDTXaht8PgND6TksAvusvO32uC74jVAF/N1nrzk
	MdvU7WnRhy5iNbHJ26dp8iriorfjOqGhOxArnTyGihstJqYu1Dv+qAf+ESYVK+o1r4Hm
	APNk8z19rblHd4EDVvBZ/4YVWA7jkM5m56cRi8joJieKjomAoR6rymcc1EaWXHSslYqt
	b2feQthcfdOJ9t4wMCYFa25k4N3DAwFE40ECR/RLmyKuUEJne6Zq5wQRICo2y4y3///1
	pbS8rPhRDwK2dFeXau6TXBFLZA/5wyCG1BcqoQDkxcL1B9ueOAvsMW5RtsQbElpPqz4V
	YhbQ==
X-Received: by 10.194.5.234 with SMTP id v10mr14915434wjv.45.1411320884540;
	Sun, 21 Sep 2014 10:34:44 -0700 (PDT)
Received: from ?IPv6:2a02:1205:501d:9350:863a:4bff:fe50:abc4?
	([2a02:1205:501d:9350:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id cz3sm9544515wjb.23.2014.09.21.10.34.43
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 21 Sep 2014 10:34:43 -0700 (PDT)
Message-ID: <541F0559.1050003@gmail.com>
Date: Sun, 21 Sep 2014 19:05:29 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Chainloadig from grub2 to isolinux
References: <20140702124650.683dd1a1@rsbsd.rsb>	<20140702163755.50be186b@rsbsd.rsb>	<20140702175254.5bc1b2ab@rsbsd.rsb>	<53CD678D.6090704@gmail.com>	<CAKcyEGq9fJDEU5B=JBRJghQ5yF_YH-j9GPdhjLyjT0DETi9L5w@mail.gmail.com>	<20140722005525.0872c093@rsbsd.rsb>	<CAKcyEGq4SCY+FgRkiOKXgEy4-4YOcf2SwojQgZZJ21hdeoxEVQ@mail.gmail.com>	<20140807175225.4ecdfcbd@rsbsd.rsb>
	<53E3BE68.1080703@gmail.com>
In-Reply-To: <53E3BE68.1080703@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="SLWnXpe0UMuXdPSvmdXA3iAwSkHIfdD08"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::235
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
X-List-Received-Date: Sun, 21 Sep 2014 17:34:52 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--SLWnXpe0UMuXdPSvmdXA3iAwSkHIfdD08
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 07.08.2014 19:59, adrian15 wrote:
>=20
>   Probably the most intelligent workaround for this problem is doing an=

> isolinux.cfg, pxelinux.cfg or syslinux.cfg parser for grub2 in a simila=
r
> way to the menu.lst parser.
GRUB already has isolinux parser. But the case of booting ISOs is
different because config to boot CD and ISO is different, you can't
reuse isolinux files without distro-specific dirty hacks. If you have an
idea on how to inject iso filename info isolinux config nicely, I'm all
ears.


--SLWnXpe0UMuXdPSvmdXA3iAwSkHIfdD08
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlQfBVkACgkQmBXlbbo5nOt5MAD/SBpKDURQGlwdH6WpFVspMyWC
9J5yasgdHTDyuI39q0cA/jV0M6Wsyh2u0/2OI14lXOTj/3W4l+lygbEwHfzom8EI
=tRr6
-----END PGP SIGNATURE-----

--SLWnXpe0UMuXdPSvmdXA3iAwSkHIfdD08--

