Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z0X7p-00051V-AN
	for mharc-grub-devel@gnu.org; Thu, 04 Jun 2015 11:32:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42309)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z0X7m-0004yn-9v
	for grub-devel@gnu.org; Thu, 04 Jun 2015 11:32:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z0X7i-0002ax-8k
	for grub-devel@gnu.org; Thu, 04 Jun 2015 11:32:06 -0400
Received: from mail-wi0-x234.google.com ([2a00:1450:400c:c05::234]:33008)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Z0X7i-0002ao-0Q
	for grub-devel@gnu.org; Thu, 04 Jun 2015 11:32:02 -0400
Received: by wiwd19 with SMTP id d19so25531962wiw.0
	for <grub-devel@gnu.org>; Thu, 04 Jun 2015 08:32:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=tfsPSmJz32Q6GvTR6EGga3AlPf6GhJaX64y95HEFqeA=;
	b=f6FnBX+cpRcaPUjnGFabIpj+9PdKhb4vT0SHC6MjkeE5lDXXYrJ8o2jOeAt+pBTmET
	pIXFC5oAofXkZBTZCdwYo0bS78YkHm1oSTQr7EhjRCyBLuKHvYNNPWY3JBntbEVTgrty
	QgKp6jaQKZqxf+7Vw+8wMA9BvBLcgZxaZmi0UW2Y6r309g8YRSuoqWKDM2MJ/15QGQzm
	wDNc/iEC4c2SwsxpXTVciXZgBxuP3xKcu4SFc7xg3FNUbJXsNQQwcqgr5IRM0HVymNXY
	S/4egWGhLxkDdDY3PnMAq34AiR+O6YrCmaADDa37533LowmtYpVMOGbpB5inNXGfmcbz
	zw7Q==
X-Received: by 10.180.94.168 with SMTP id dd8mr51984748wib.76.1433431921291;
	Thu, 04 Jun 2015 08:32:01 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id u6sm6246442wjy.13.2015.06.04.08.31.59
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 04 Jun 2015 08:31:59 -0700 (PDT)
Message-ID: <55706F68.5080100@gmail.com>
Date: Thu, 04 Jun 2015 17:31:52 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.7.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: multiboot2.h & multiboot_header_tag_module_align
References: <B82A32A2-6542-40DC-9271-B42E9184AB17@me.com>
In-Reply-To: <B82A32A2-6542-40DC-9271-B42E9184AB17@me.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="1JJHAAvnWRTJNGCpdREAQRdOae0TAblUX"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::234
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
X-List-Received-Date: Thu, 04 Jun 2015 15:32:07 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--1JJHAAvnWRTJNGCpdREAQRdOae0TAblUX
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 04.06.2015 14:18, Toomas Soome wrote:
> hi!
>=20
> i know this tag (multiboot_header_tag_module_align) is not really used,=
 but it still would be nice if the copy/paste error of the actual structu=
re would be fixed;)
>=20
Can you propose a patch?
> rgds,
> toomas
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--1JJHAAvnWRTJNGCpdREAQRdOae0TAblUX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlVwb24ACgkQmBXlbbo5nOu1CQD+MQ9PLhe0Ayrlz4IK+nGmLNn7
P98QeUPoNXqn6djVCbUA/1J24Rr1egoBr5KN0wxoJhQkfqrnYsEdlQRoikKenD4K
=iBHr
-----END PGP SIGNATURE-----

--1JJHAAvnWRTJNGCpdREAQRdOae0TAblUX--

