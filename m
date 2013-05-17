Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UdJAL-0000QO-V9
	for mharc-grub-devel@gnu.org; Fri, 17 May 2013 07:49:41 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45031)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UdJAJ-0000QG-24
	for grub-devel@gnu.org; Fri, 17 May 2013 07:49:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UdJAI-0005Ag-36
	for grub-devel@gnu.org; Fri, 17 May 2013 07:49:38 -0400
Received: from mail-ea0-x236.google.com ([2a00:1450:4013:c01::236]:62801)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UdJAH-0005AU-Sl
	for grub-devel@gnu.org; Fri, 17 May 2013 07:49:38 -0400
Received: by mail-ea0-f182.google.com with SMTP id r16so2512920ead.13
	for <grub-devel@gnu.org>; Fri, 17 May 2013 04:49:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=+73r/eXJUZv9Ye2S+PS/6AiEWV7y3j1WTP4/rLCzUp8=;
	b=jrl/BU3AbpupXONG5N4CyJrhkTeTm7q6NGKUrhTmzwe+RawcuiU7XZL5WlJerskI3C
	QVXUu15Hz7vJCj5xYFePEstyme9t6Fho/cT2zb7k4kYsU/6NT30PGrnROFrxeCS3KOVs
	BdsFZFqK9m2IXoCsrWX8sRye/Ri5G2bmD6BECDNtbQmYwQU0J0FQs9eaWJkhtToOA0KD
	PLh6IpigpAS1i600At5O1GmlbHEqBSfBs68Kws18UBS6tzfIpCBT8pdcLhbTorgkd5mN
	9deZgjwzsWtVl/bqaEAyIzpo1CGWnnE9k5pqL+3uPnOrFWTfRLZE/7IjbZHT6UPLYQir
	4EJA==
X-Received: by 10.15.35.71 with SMTP id f47mr90645691eev.15.1368791376942;
	Fri, 17 May 2013 04:49:36 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPSA id
	c42sm18153761eeb.10.2013.05.17.04.49.35 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 17 May 2013 04:49:35 -0700 (PDT)
Message-ID: <5196194E.4020600@gmail.com>
Date: Fri, 17 May 2013 13:49:34 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 5/7] add imported "FDT" module for flattened device tree
	operations
References: <CAF7UmSz+Fz0ZNhK_UKGZefe=W0qJVEsK0SKrTJwqm_4-F8g5Tw@mail.gmail.com>
	<5158EDEC.1030606@gmail.com> <5159B905.9040601@gmail.com>
In-Reply-To: <5159B905.9040601@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigDE26402D1F6D733A58E781BF"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::236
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
X-List-Received-Date: Fri, 17 May 2013 11:49:40 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigDE26402D1F6D733A58E781BF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I applied this to ARM branch after fixing several grave problems
including attempts to free statically allocated memory. The files
originally didn't even compile.
On 01.04.2013 18:42, Francesco Lavra wrote:

> On 04/01/2013 04:16 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrot=
e:
>> Could you put the library itself into a separate tar rather than patch=
?
>=20
> I recall you saying a few months ago that you'd prefer rather without
> libfdt. In fact, libfdt contains much more than what is needed by GRUB.=

> I rewrote the FDT-related functions needed by GRUB (using GRUB's naming=

> convention) and put them in the standalone files grub-core/lib/fdt.c an=
d
> include/grub/fdt.h. The .c file would need to be included in the linux
> loader module. I also changed loader/arm/linux.c to use the new functio=
ns.
> Attached are the needed files; the loader code already contains the
> changes which I proposed in my review of Leif's patch, but supports EFI=

> only, not U-Boot. Also, my code is not completely tested yet, I just
> wanted to send it out to get your feedback.
>=20
> Regards,
> Francesco
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enigDE26402D1F6D733A58E781BF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGWGU8ACgkQNak7dOguQgkAswD+JbKnnMXQz40zp/4a71rOVOYA
Y3OjfzKFbJbmdOK+2KgBAJQsCK7Igw5IGQE4csOVQ+mmxKBSv88Ebiw2+vf37S8P
=yNnl
-----END PGP SIGNATURE-----

--------------enigDE26402D1F6D733A58E781BF--

