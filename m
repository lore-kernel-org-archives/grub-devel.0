Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VhmE9-0007NJ-OE
	for mharc-grub-devel@gnu.org; Sat, 16 Nov 2013 15:12:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40925)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhmE3-0007N4-Dv
	for grub-devel@gnu.org; Sat, 16 Nov 2013 15:12:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhmDy-0001Cc-3M
	for grub-devel@gnu.org; Sat, 16 Nov 2013 15:12:15 -0500
Received: from mail-ea0-x22b.google.com ([2a00:1450:4013:c01::22b]:43896)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VhmDx-0001CS-SH
	for grub-devel@gnu.org; Sat, 16 Nov 2013 15:12:10 -0500
Received: by mail-ea0-f171.google.com with SMTP id h10so1652994eak.30
	for <grub-devel@gnu.org>; Sat, 16 Nov 2013 12:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ViYIDHw8+bdSov1AMw48MhhF3kCQHPpZ5fASZcYrmWY=;
	b=lS7reCQW0MOHpf30rafXQlUj0sQ9PTZXAJA/4aKY2/ytVex06V00FFKj5ixj1PIBaG
	dliU773BtA3RHTcI7VZFs0d233yb5h7uS5yhTPZ6E1C5ApGvgdTR8UYKQWcXdcTlqdfx
	N1Y6omIjMwygPtWhlHLT+FgbTIiS8atCpXM0B2ilN2ncahFsX44VUEuzwDJS7sm0kr0Z
	s4Vb8T2bpSHh0bGMqFbNLVmeb0YENR/TfGEIwrev1O3WVoWT9TgOyRWhBtGCEoKHLwu4
	v7dfKe+4fMCNIa1UlNU0JGL4pXmks3xDO3J0Y0gd9eSfmSwUf8DmmgwVC8tvGKWjjhFU
	aILg==
X-Received: by 10.14.107.133 with SMTP id o5mr170259eeg.110.1384632728903;
	Sat, 16 Nov 2013 12:12:08 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	o47sm19844609eem.21.2013.11.16.12.12.08 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 16 Nov 2013 12:12:08 -0800 (PST)
Message-ID: <5287D197.6070300@gmail.com>
Date: Sat, 16 Nov 2013 21:12:07 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Install_c merge intention
References: <527E2FBD.6060501@gmail.com>
	<20131116235225.133d6fcf@opensuse.site>
In-Reply-To: <20131116235225.133d6fcf@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2JITETVRASNRQKHPCBEHX"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22b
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
X-List-Received-Date: Sat, 16 Nov 2013 20:12:20 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2JITETVRASNRQKHPCBEHX
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 16.11.2013 20:52, Andrey Borzenkov wrote:
> =D0=92 Sat, 09 Nov 2013 13:51:09 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> Hello, all. install_c is feature complete and I intent to make it
>> upstream unless issues are raised until 16 Nov. It's available under
>> http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/install_c
>>
>=20
> Hmm ... I noticed that you set quite a number of options as
> OPTION_HIDDEN. That is fine, they are not meant for everyday use, but
> how should users become aware of them? Read the source is not really th=
e
> option here (oops, pun unintended). They are not documented in grub.inf=
o
> either.
>=20
> I hoped arpg provides some way to show them (--help-all or similar) but=

> apparently not.
>=20
> Those options were shown before so it can be considered regression.
>=20
> Any ideas how to handle this?
>=20
I added --no-bootsector for skipping grub-setup stage and accept
incredible arguments to grub-setup as synonym to --no-bootsector
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2JITETVRASNRQKHPCBEHX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKH0ZcACgkQmBXlbbo5nOt2hAD/V0l4MSJr2TrDb3jMmIXEoaMH
J95FACDR5UwsSg3QLfMA/06AS/rdpcSLw+lOHyVSHykO1+1X4/QTSkTIy7YP1SzQ
=dILm
-----END PGP SIGNATURE-----

------enig2JITETVRASNRQKHPCBEHX--

