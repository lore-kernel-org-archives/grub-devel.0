Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8REE-0002KV-Km
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 22:47:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8REC-0002JZ-QC
	for grub-devel@gnu.org; Mon, 16 Jun 2008 22:47:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8REA-0002J3-Rf
	for grub-devel@gnu.org; Mon, 16 Jun 2008 22:47:24 -0400
Received: from [199.232.76.173] (port=51334 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8REA-0002J0-Mm
	for grub-devel@gnu.org; Mon, 16 Jun 2008 22:47:22 -0400
Received: from ik-out-1112.google.com ([66.249.90.181]:25702)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1K8REA-0005wX-BA
	for grub-devel@gnu.org; Mon, 16 Jun 2008 22:47:22 -0400
Received: by ik-out-1112.google.com with SMTP id c21so4391031ika.2
	for <grub-devel@gnu.org>; Mon, 16 Jun 2008 19:47:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=wA1xR+vlqOW5Zk6bbht9UypMg8P8CjA6XQgMBGQoteg=;
	b=eJHrlbKZQ0IpgVbBUz7SaHJQJ2G+7DuBGioDsdOgmgHVwGVx9GCoVWdUwVXVpJKtD+
	ty0VEFIFZzSLtcsVw7mPi0iFXqsBQgCRmUEnAz0tdqmRL3id2eS0nyetFOSXQu4qeRAt
	RgDzJbnUSGOaeHMx8zDHYLXubY+5PWKug1cxU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=g0PATEnxuaLi8bdlbNi2GILD/rWjMzO/EG79pd1X+1n6aMFPwvk2SYRwI7bDwX3OWB
	+r43iNvSUFphQlxW7raXxOiSKxHRkzqOtr54/AtDJgNQSkoIkVxwkdltg66xSMypDNuN
	JrbYAUj1IEEI6mFLbKGARfCc7sPX3YmY617Cc=
Received: by 10.210.47.7 with SMTP id u7mr6905267ebu.147.1213670840943;
	Mon, 16 Jun 2008 19:47:20 -0700 (PDT)
Received: from ?192.168.1.101? ( [213.37.137.93])
	by mx.google.com with ESMTPS id c24sm9747176ika.4.2008.06.16.19.47.19
	(version=SSLv3 cipher=RC4-MD5); Mon, 16 Jun 2008 19:47:19 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806161903y63a30b6m7e56da1fd367bfb3@mail.gmail.com>
References: <20080615174819.GA3506@thorin> <1213576320.12833.3.camel@dv>
	<ca0f59980806152330l4345be3eu9ba33609e81c3e3b@mail.gmail.com>
	<20080616091535.GA17206@thorin>
	<ca0f59980806160403m3ac170b9u10df79138fdadb72@mail.gmail.com>
	<1213615227.6330.3.camel@localhost>
	<ca0f59980806160447h7875e703qb59902b1d05789ee@mail.gmail.com>
	<1213618146.6330.6.camel@localhost>
	<ca0f59980806160537k2f0f9171je3c70250f255b811@mail.gmail.com>
	<20080616213116.GC6108@thorin>
	<ca0f59980806161903y63a30b6m7e56da1fd367bfb3@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-affn5FFfwjagA+Jixk7C"
Date: Tue, 17 Jun 2008 04:47:49 +0200
Message-Id: <1213670869.6330.12.camel@localhost>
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
X-List-Received-Date: Tue, 17 Jun 2008 02:47:25 -0000


--=-affn5FFfwjagA+Jixk7C
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El mar, 17-06-2008 a las 10:03 +0800, Bean escribi=C3=B3:
> The decompresser is about 2K, we should also exclude the uncompressed
> part at the beginning of kernel, but there is still plenty room left.
The problem is not just the decompresser size itself, but how much
memory it uses. LZO is pretty special (though not unique) in that its
requisites in that area are very low; as low as just the source and
destination buffers. With LZMA (and other algorithms) we would need
intermediate buffers and other memory-consuming things like dictionaries
and such. I'm neither a compression expert nor an assembly guru, but the
tradeoff might not be up to the task.

--=-affn5FFfwjagA+Jixk7C
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASFcl1KSl+Fbdeo72AQIJfA/8CzAzXDFFy9aKc9QoGZDfh3O+HGH/dc4i
RHbxd5FAfq7/yom2Sy/OvLmUqMYCg+5xiNEhvW/9SaBfDLmMNGMPWech4E4rl9m4
7Okl9ZuHLTRvQwZ1JgFrpnXpfL/mvDYLFBiUQKTHdsrEFoV+gvxoiD4oNLnkVuG7
nQGT0s1lHVIvETDcMjO0FCpD9uXAJ/Irk++JsBhwuUNDuXuT/yXhBbolXcT2PJ7Q
Y0ed0m/qym867Jz6pUm9/vG/AF7d35ZqgNv+GiHro/Cj6f1cmgCEDkon5up/x3Gs
UyVShd8Z9NoLBAFmr0c40GpKVmcQtxGwJvoo8U95NTZRgknEG3pd6R5zp5AYyNWQ
Oq6mEtoZNPMKkhxOr4VNGVkiAux+pvsiIOHoY+FLICOto45jrRSh0t60NsR/Yq8k
lsTERfrPVSc4187iS4zz1Oe1fCTXdUhErBcrdGifoMEohb4i7Qw/VMVdqkUTjSzq
FF/CZEcAiSIDc3Ah7fT0op0TK2WeAKwzg3LDTkUgY7Xktydn6BYWEeRgcqImecA7
S5mmPas/Xuzw9k3kG1nG9F3+E0MObMU74GCgz3VS8Vxyi/SCfDh7mue+5nMVUzMX
sdCo2gtVbKoAlXSEFvt420jd0NSnosWINzB7n7fumcR58CFfPwmZYOYwgJSPYzp+
SXGRjwCCTpk=
=se00
-----END PGP SIGNATURE-----

--=-affn5FFfwjagA+Jixk7C--



