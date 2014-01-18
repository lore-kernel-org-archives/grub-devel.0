Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4XjP-0005kc-KI
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 10:22:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33947)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4XjF-0005jb-KC
	for grub-devel@gnu.org; Sat, 18 Jan 2014 10:22:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4Xj7-0003mp-88
	for grub-devel@gnu.org; Sat, 18 Jan 2014 10:22:33 -0500
Received: from mail-ea0-x22c.google.com ([2a00:1450:4013:c01::22c]:40283)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4Xj7-0003ml-0v
	for grub-devel@gnu.org; Sat, 18 Jan 2014 10:22:25 -0500
Received: by mail-ea0-f172.google.com with SMTP id g15so1690338eak.17
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 07:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=dzIH+L+exW0Bo/U26XF8DkWblW4ibvJJ0tFaaBsbedY=;
	b=npJc6pGh5RVybimxAe+e6W5aCDmPc0axVZRiZjmuM7kQhWFe133vJnXEwldZB/PhAS
	aGOgPWpybdZ/FtRmOrjT+iEAZpTg2+FzSP/0l0WkJck9yJaE6pp55Mv7cYBzxMLKWzBU
	8zvy3DZuGamUuTQymvvnS8RFdeLS7NT3UO6Eg4hp/zcJ/OYi2va9CsLaY7XbjfimOHnI
	8Xu+9d5JnBiNu6h5lqejwv2ndEIR/VHfsZdcLDM13nGtKkhhnGari94USJAU8Eis/wZD
	H+1iCstCzKFtiBFycZihEXOPvSOGLG7U17M/pOP/ivc+yRH6si5ysWLM1uF+NrDrQx/B
	1RUw==
X-Received: by 10.14.114.70 with SMTP id b46mr614773eeh.84.1390058543818;
	Sat, 18 Jan 2014 07:22:23 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id 7sm36013767eee.12.2014.01.18.07.22.22
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 07:22:22 -0800 (PST)
Message-ID: <52DA9C2D.3070501@gmail.com>
Date: Sat, 18 Jan 2014 16:22:21 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Use _W64 to detect MinGW W64-32 instead of
	_FILE_OFFSET_BITS
References: <1388311800-27081-1-git-send-email-arvidjaar@gmail.com>
	<1389668746-1117-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1389668746-1117-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="8MWEdAeoTGUAsWHoAuQaBN4LGWjgk6mP9"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22c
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
X-List-Received-Date: Sat, 18 Jan 2014 15:22:42 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--8MWEdAeoTGUAsWHoAuQaBN4LGWjgk6mP9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 14.01.2014 04:05, Andrey Borzenkov wrote:
> +/* 32 bit on Mingw-w64 already redefines them if _FILE_OFFSET_BITS=3D6=
4 */
Do you mean 64-bit ?


--8MWEdAeoTGUAsWHoAuQaBN4LGWjgk6mP9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLanC0ACgkQmBXlbbo5nOt7pgD/VcwgRliow3giTZ0qb9X1LzX0
gm6Lp+q5GpC9T51Vn8oBAI0mOTrxbBqrR0QEN5LloVmiooHpOvUGOo0ZXNNBHI88
=gYdk
-----END PGP SIGNATURE-----

--8MWEdAeoTGUAsWHoAuQaBN4LGWjgk6mP9--

