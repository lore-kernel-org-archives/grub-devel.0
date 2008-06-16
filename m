Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8DW0-0005HU-BQ
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 08:08:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8DVy-0005Fa-SQ
	for grub-devel@gnu.org; Mon, 16 Jun 2008 08:08:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8DVx-0005Da-Ez
	for grub-devel@gnu.org; Mon, 16 Jun 2008 08:08:50 -0400
Received: from [199.232.76.173] (port=37516 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8DVx-0005DQ-3u
	for grub-devel@gnu.org; Mon, 16 Jun 2008 08:08:49 -0400
Received: from an-out-0708.google.com ([209.85.132.248]:30298)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1K8DVw-0001NC-G2
	for grub-devel@gnu.org; Mon, 16 Jun 2008 08:08:48 -0400
Received: by an-out-0708.google.com with SMTP id c38so960203ana.84
	for <grub-devel@gnu.org>; Mon, 16 Jun 2008 05:08:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=Tdj/Z6OgU4vcFb4dZpiTclTrlJwT2VfPo1Gk11o+Aw0=;
	b=OJqOp3ecfhV+u+DFwvmWXZHwD5VremMKl/HnCZWUYypW0fNMPzYdV+jmYO+WhXt2iI
	JKEoK1JTHl5Z8aOJ+wRHp8+d//iAKpr4CYUVaazXQjlf62PduHIHwJYghQYo0IvF1gBX
	hwq0h0SFq8W7UUlzeN5BNSIs8x6sV9xt3NsQY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=MbzQlDmYaIg4c7zmEGfKPkbZb5FFXmJmdsOC6RVWDyi8Q1/JRYpFkYXuAInArIM9F7
	Ibio1IZ2AB7kDXFADiPavuXNtbfbScmeku2yjlgZ1TXDmYbL1lPehp1NfdnJ50hUHqRy
	6rItBqBtksuac6dbxbPePVDa4dTkazoF57gD4=
Received: by 10.100.108.20 with SMTP id g20mr8353824anc.105.1213618126511;
	Mon, 16 Jun 2008 05:08:46 -0700 (PDT)
Received: from ?192.168.1.101? ( [213.37.137.93])
	by mx.google.com with ESMTPS id c30sm9362685ana.27.2008.06.16.05.08.44
	(version=SSLv3 cipher=RC4-MD5); Mon, 16 Jun 2008 05:08:45 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806160447h7875e703qb59902b1d05789ee@mail.gmail.com>
References: <20080615174819.GA3506@thorin> <1213576320.12833.3.camel@dv>
	<ca0f59980806152330l4345be3eu9ba33609e81c3e3b@mail.gmail.com>
	<20080616091535.GA17206@thorin>
	<ca0f59980806160403m3ac170b9u10df79138fdadb72@mail.gmail.com>
	<1213615227.6330.3.camel@localhost>
	<ca0f59980806160447h7875e703qb59902b1d05789ee@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-IHWtP+bYEMx4XpqM8THC"
Date: Mon, 16 Jun 2008 14:09:06 +0200
Message-Id: <1213618146.6330.6.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] split floppy support off biosdisk
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 16 Jun 2008 12:08:51 -0000


--=-IHWtP+bYEMx4XpqM8THC
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El lun, 16-06-2008 a las 19:47 +0800, Bean escribi=C3=B3:
> Well, I did some testing a while ago, the result is in:
>=20
> http://lists.gnu.org/archive/html/grub-devel/2007-12/msg00114.html
>=20
> Even with lzo compressed image core.img, lzma can save up to 5K.
>=20
You mean that even with an already compressed LZO image, LZMA can
further compress it another 5 KB? Then I guess we're in! The only
problem of LZMA that could become a blocker is it's expansive memory
use, but the core image is small enough not to need more that a few KBs
of memory for decompression, I hope.

--=-IHWtP+bYEMx4XpqM8THC
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASFZX4qSl+Fbdeo72AQJXYxAAm898U+FPXTUyVusEYnkO0u4WMWSHJJM3
tKkfgRuusF6ZgvDoQwmKgPo7WaUmULd2blGBaXMBpmkS3w9QSGnDVxr4SLHbaJ9q
+X5ocVVYHgTAn1ZgPNhAwVOzzaozPQK2B6W04HtWrNM4UY3xHeUt/tma+BE2htIM
6FHhDpy4mvzyWZ2dMOZaeYqlXj2oFL4zb8WKAKX+7vDNUZ60ufjPIEGrXkJp0Xmj
WGgmwoEXsqVyb1ecpBuR5zWqbKrsAZeSFeQE4gee9NC/ii+uwAI8OL+ZlWSqyVD1
YgwD7LKi5ZQk/14tqZxUXat40kSZhJF7oL+R7g5gvmq6tFuMlqNCO6Acbi+E+HHm
UZlElD5vZiQP7ILPQHrZyo4ghrTWH3OgUyb4KsdQLnVHlrAYYDdOldlTbJHJket1
TRz2Ed+ZVxdR9bMjcXCqx5U6V2sRmqM2dllqa5fAmcsoujBaOvkdKMzTHh7E07Hv
E0xies3RNK/5OJC0BYMWAi5vB4CJFG1uujyUhVa604N20ZsvGSZyyoblVQcsAeak
yn+MmBk7VPh7T/iIqc7kYdNEd/O2REVqbEO8V4d1BkJW1j5VPseQM3KNRybLzl6L
JLPiqohDE5k6W/DGR0sn77mleuE5yXK2fGLfAbRyaJE1/kzhfm9XXsp0hNk4LnmS
1pyGShPm9zg=
=YeXs
-----END PGP SIGNATURE-----

--=-IHWtP+bYEMx4XpqM8THC--



