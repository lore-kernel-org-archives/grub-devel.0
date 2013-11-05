Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VdXVU-0006r9-V4
	for mharc-grub-devel@gnu.org; Mon, 04 Nov 2013 22:40:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47064)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VdXVO-0006r2-1P
	for grub-devel@gnu.org; Mon, 04 Nov 2013 22:40:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VdXVI-0001QR-Lq
	for grub-devel@gnu.org; Mon, 04 Nov 2013 22:40:37 -0500
Received: from mail-ea0-x22c.google.com ([2a00:1450:4013:c01::22c]:47262)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VdXVI-0001QM-Dj
	for grub-devel@gnu.org; Mon, 04 Nov 2013 22:40:32 -0500
Received: by mail-ea0-f172.google.com with SMTP id r16so3906804ead.31
	for <grub-devel@gnu.org>; Mon, 04 Nov 2013 19:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=4hKTLIu+SDfl7vJYaHcubFEtngLxEhzdLHoV2/AdmSA=;
	b=CshYKyOlIsNr+SMedOKBi4SdYkEomUYOTB5POsE6FcM2dre6mKmRp9pcRJVwHNB8is
	vD9VC9j5A2LKV04HJxGrT1AEKOW9GjnJw3R8H5NjAFnmWZTLWDuu/a402LePlv0bgxCd
	QTYrMkMxCcu+E/P2SFJSSTJ3Bc5TBTvwllT+aAy+X3JgxdsjYT8htHu+0L9XB55/cu+v
	nDwMFlkbXl/LfU0Gkf6Jw29moUrD+ISufZ0jDuZVfElhVSVKmIb/f5XLcYNrWyqRQHg3
	k0BTrcnQcxRDZUikNhXKCX7nOTiDTTLhazWWDmx2nTKoFh4deCqAT7bBHbQE05xibGK2
	BuKg==
X-Received: by 10.14.113.137 with SMTP id a9mr21434621eeh.3.1383622831583;
	Mon, 04 Nov 2013 19:40:31 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id k7sm54613636eeg.13.2013.11.04.19.40.30
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 04 Nov 2013 19:40:30 -0800 (PST)
Message-ID: <527868AD.6040306@gmail.com>
Date: Tue, 05 Nov 2013 04:40:29 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: "xen-devel@lists.xen.org" <xen-devel@lists.xen.org>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: GRUB2 XEN PV port is able to boot linux
References: <5278687B.70007@gmail.com>
In-Reply-To: <5278687B.70007@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2XCUPUVXLGIIKMRRPSRLP"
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
X-List-Received-Date: Tue, 05 Nov 2013 03:40:43 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2XCUPUVXLGIIKMRRPSRLP
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.11.2013 04:39, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> For now it's 64-bit only but it works. I've also tested with netbsd and=

> GNU mach. All of them work as well as when launched directly from
> hypervisor.
Forgot the most important thing: it's available under
http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/newports/xen



------enig2XCUPUVXLGIIKMRRPSRLP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ4aK4ACgkQmBXlbbo5nOsF9AD+LTraKdK5lmUjWhw4fr0S5yMz
Y/h1EoJNUm0qmD2ZWfsA/i4HE3aWS0iOMldrCwTAoCj2kQ8IDVz99g2kVqvg9bM5
=4MHu
-----END PGP SIGNATURE-----

------enig2XCUPUVXLGIIKMRRPSRLP--

