Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2pZi-0007N3-Pm
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2014 17:01:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50315)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W2pZb-0007Ad-4Y
	for grub-devel@gnu.org; Mon, 13 Jan 2014 17:01:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W2pZV-0007BI-Un
	for grub-devel@gnu.org; Mon, 13 Jan 2014 17:01:31 -0500
Received: from mail-ee0-f54.google.com ([74.125.83.54]:62037)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W2pZV-0007BC-PW
	for grub-devel@gnu.org; Mon, 13 Jan 2014 17:01:25 -0500
Received: by mail-ee0-f54.google.com with SMTP id e51so2894919eek.13
	for <grub-devel@gnu.org>; Mon, 13 Jan 2014 14:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=NR0dHXmdUvl4xed7hMcqnhbzFhvoVMmqEVvfvtm8PB0=;
	b=RJvgJ5n2D0zr9MpbH2ZgHbu2YjgpnbvagQPNmWNnLFeX0wJNrmBecxByKpqRNkNQzY
	+2N5JrisJSADB7ihuYJj3VKBcNfJT62Y+Cuux44SJTGDcWVwIj6uhC0OGNMPXEfFZDec
	DqKQwq4NQgSwKOc0c3cCr44Uetv9E91I8Eh8laPEzWr19zoQfYEv+cVwVDKQSW7ctA7w
	Pxkrzf7dKzzBAnMQ924OzHcfjHUC3Cpeyzd4Mrv8C9yRGJ4Dh4evWrnbf36gOdO5NCob
	UmG++xUr/TzC8Hx3OcHbdoQt+UJE01Q7cUguz8exK6kfboPr0r+M6P9NZkFirghntEqh
	LtSg==
X-Received: by 10.15.48.201 with SMTP id h49mr29941647eew.43.1389650450008;
	Mon, 13 Jan 2014 14:00:50 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id z46sm5248838een.1.2014.01.13.14.00.48
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 13 Jan 2014 14:00:48 -0800 (PST)
Message-ID: <52D4620F.5000805@gmail.com>
Date: Mon, 13 Jan 2014 23:00:47 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: conflicting types for 'grub_list_push' on MinGW (include loop)
References: <20140113221705.4fa58f60@opensuse.site>	<20140113183341.GA16811@riva.ucam.org>
	<20140113234455.0dfb7b9b@opensuse.site>
In-Reply-To: <20140113234455.0dfb7b9b@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="tLvjGLDkO5RWo6qgmkpIM0FlGlQC9BJNs"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.54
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
X-List-Received-Date: Mon, 13 Jan 2014 22:01:36 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--tLvjGLDkO5RWo6qgmkpIM0FlGlQC9BJNs
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.01.2014 20:44, Andrey Borzenkov wrote:
> =D0=92 Mon, 13 Jan 2014 18:33:41 +0000
> Colin Watson <cjwatson@ubuntu.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>> On Mon, Jan 13, 2014 at 10:17:05PM +0400, Andrey Borzenkov wrote:
>>> I'm not sure what to do here. list.h needs misc.h apparently only for=

>>> definition of ATTRIBUTE_ERROR which in turn does  not appear to be us=
ed
>>> anywhere else. This is not fatal so may be can be ignored for now, bu=
t
>>> still would be nice to clean up.
>>
>> Maybe we could instead move grub_strtol into grub-core/kern/misc.c,
>> after which we'd no longer need to include <grub/i18n.h> from
>> <grub/misc.h>?
>>
>=20
> I'd rather move compiler features into separate file (like
> grub/compiler.h) and include it from misc.h and separately from list.h.=

>=20
This would be a good idea.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--tLvjGLDkO5RWo6qgmkpIM0FlGlQC9BJNs
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLUYg8ACgkQmBXlbbo5nOuzbgEAonVmvsexJVI40+P+R7Sixcjp
9wLaYJEEIxb39Kgp89UA/0dRBokfUmDhJuYjcGl6jHt0V/AIwSolHQv4VaDPh1XP
=1LH/
-----END PGP SIGNATURE-----

--tLvjGLDkO5RWo6qgmkpIM0FlGlQC9BJNs--

