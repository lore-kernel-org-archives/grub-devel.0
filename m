Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NVOqv-0001DH-FA
	for mharc-grub-devel@gnu.org; Thu, 14 Jan 2010 07:31:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NVOqs-0001Cc-Ni
	for grub-devel@gnu.org; Thu, 14 Jan 2010 07:31:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NVOqn-00017e-G2
	for grub-devel@gnu.org; Thu, 14 Jan 2010 07:31:01 -0500
Received: from [199.232.76.173] (port=53469 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NVOqn-00017T-AS
	for grub-devel@gnu.org; Thu, 14 Jan 2010 07:30:57 -0500
Received: from mx20.gnu.org ([199.232.41.8]:10393)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1NVOFm-0006rM-PV
	for grub-devel@gnu.org; Thu, 14 Jan 2010 06:52:42 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NVO5e-0004bi-4u
	for grub-devel@gnu.org; Thu, 14 Jan 2010 06:42:14 -0500
Received: by bwz7 with SMTP id 7so17440346bwz.26
	for <grub-devel@gnu.org>; Thu, 14 Jan 2010 03:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=D6sPB6PTftgR1IuAg78TgGit+/U2Q3RJ22Y137IrPkI=;
	b=unxnlMU0vQi0h4/6WxvhLxPjcNFAE7IfLgd+IYke4PakikNROLR5fcNYBNnl3uPTB/
	SeKdrz/kiJJcNjeFnsmNK71vcZUBhE4tmgGQkUKEd4uh0ZZkbSMjrnM/vfUUnlTS6XxW
	AgDtG+xZgBRg+AXVmAQFvEVETRs0m4PBdYspw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=GbN6lK404/Vd9xdutFmB3KXxhdvEXyDQfiJRR8wZluVcI8cGynttOIIx3cL6KR4+FI
	P9URCFxGgJrw7NC2nBxAOMIiEeJvcoYN4bjk0meZaMPyeWKMcnVmuZONOdNUjyLssHtl
	E5IzmgKFPbCVRQ9UIJGw/zj6ds0ocTohZMSXE=
Received: by 10.204.7.197 with SMTP id e5mr363983bke.184.1263469332341;
	Thu, 14 Jan 2010 03:42:12 -0800 (PST)
Received: from debian.bg45.phnet (125-115.203-62.cust.bluewin.ch
	[62.203.115.125])
	by mx.google.com with ESMTPS id 14sm262159bwz.1.2010.01.14.03.42.09
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 14 Jan 2010 03:42:10 -0800 (PST)
Message-ID: <4B4F030A.4030105@gmail.com>
Date: Thu, 14 Jan 2010 12:42:02 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4B4A160B.6010908@gmail.com>
In-Reply-To: <4B4A160B.6010908@gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig32D84CC5C44903CD290DB343"
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Manipulate mbi in abstract way
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 14 Jan 2010 12:31:02 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig32D84CC5C44903CD290DB343
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> It cleans up some mess in grub_multiboot and allows easier code sharing=

> with upcomming tagged mbi
>
>  =20
Reviewed on IRC, tested with Hurd and NetBSD. Comitted

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig32D84CC5C44903CD290DB343
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAktPAxAACgkQNak7dOguQgkS1wEAprIHXy5POqpJP44nfLDj2oN+
c0BFV8lZoDpT6ZY7NhsBAKpI85LwW7/0JCqoc/5gca9udOgPr1gxrkcM6OkfHFwQ
=CjYz
-----END PGP SIGNATURE-----

--------------enig32D84CC5C44903CD290DB343--


