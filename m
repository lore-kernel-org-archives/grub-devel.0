Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U2cJG-0007Ix-9T
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2013 01:47:14 -0500
Received: from eggs.gnu.org ([208.118.235.92]:51653)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U2cJC-0007IE-Q5
	for grub-devel@gnu.org; Tue, 05 Feb 2013 01:47:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U2cJ7-0001en-Bu
	for grub-devel@gnu.org; Tue, 05 Feb 2013 01:47:10 -0500
Received: from mail-ee0-f46.google.com ([74.125.83.46]:49608)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U2cJ4-0001eL-V2
	for grub-devel@gnu.org; Tue, 05 Feb 2013 01:47:05 -0500
Received: by mail-ee0-f46.google.com with SMTP id e49so3688483eek.19
	for <grub-devel@gnu.org>; Mon, 04 Feb 2013 22:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=Yib1zxz1kfoeAjEqDpT+yuKSU7E8R+1a94Jne0LZKnQ=;
	b=Fp8RoWeVozKlyuZbvupTeU42xI4ysKfQSr1gao2nMi12dQiD2pkQ+cmmdfZeo1JtDh
	n1RzrooObjJ0fxCknaR3bDLuq6TGV4bJp5XIxm1/oO6LnrO3yBQO9HDb+sOvLpWUyI/J
	wIh/eTcrTAJGi5DgK1fX14/YFvW4C6uEQIl4cnWJixGLUrcDq4rfUBQ+c2KqTyjhsgMC
	elubT1pVbvm5KBjBEToAGQ0Vz7lCckWJ0Y6RB/aTx0jHuPofzQcsUNIgU6e4h4V14cFB
	4c5ptKO+GF5y5AuxkuVk0wbAZZ38HFZngrHKAV7d7VbqGMdxzxiLxcfV9sUZAJ3cmxl4
	ZtGg==
X-Received: by 10.14.2.196 with SMTP id 44mr81630438eef.25.1360046821475;
	Mon, 04 Feb 2013 22:47:01 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id 43sm30762348eed.10.2013.02.04.22.47.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 04 Feb 2013 22:47:00 -0800 (PST)
Message-ID: <5110AAE4.2040302@gmail.com>
Date: Tue, 05 Feb 2013 07:47:00 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Console Resolution with GRUB2
References: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
In-Reply-To: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig578BA749E7F0A3DFD11254DD"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.46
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
X-List-Received-Date: Tue, 05 Feb 2013 06:47:12 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig578BA749E7F0A3DFD11254DD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Use GRUB_TERMINAL=3Dconsole in /etc/default/grub and rerun update-grub.
Also note that there is WIP for supporting braille in GRUB.
On 05.02.2013 05:35, D.J.J. Ring, Jr. wrote:

> Hello everyone,
>=20
> I thought I'd post here as my post is not exactly help, but that also
> will be welcome.
>=20
> Prior to GRUB2 it was quite easy to change virtual console resolution.
>=20
> There are some of us who still use console without  X windows.  One suc=
h
> group is older persons who cannot see at anything except 640x480 resolu=
tion.
>=20
> Those of us who are developing www.vinuxproject.org
> <http://www.vinuxproject.org> have a nice Debian version (Vinux 2.0)
> that is CLI only and has a nice 640x480 screen.
>=20
> I have tried some of the examples I have found on the Internet and they=

> all worked until recently.
>=20
> But couldn't the boot command just be modified to be what it was once i=
n
> GRUB?  it was so simple to modify then update grub and the user had a
> bigger size font.
>=20
> Also could someone tell me now what I must do in the current version of=

> grub2 to get 640x480 resolution kept when the OS boots?
>=20
> Thanks for any responses I will receive.
>=20
> David J. Ring, Jr., N1EA <http://www.qsl.net/n1ea/>  Radio-Officers
> Group <http://groups.google.com/group/radio-officers?hl=3Den> -- Join C=
W
> email list <http://mailman.qth.net/mailman/listinfo/cw%20> -- Historic
> Morse Recordings <http://tiny.cc/n1ea>=20
> *Gopher Hole:*  gopher://sdf.org/1/users/djringjr/
> <gopher://sdf.org/1/users/djringjr/> (native or with Firefox's
> Overbite extension) or via http to gopher gateway
> <http://gopher.floodgap.com/gopher/gw?gopher://sdf.org/1/users/djringjr=
/>
> *C**hat* Skype: djringjrMSN: djringjr@msn.com
> <mailto:djringjr@msn.com>AIM: N1EAicq: 27380609
>=20
> =3D30=3D
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig578BA749E7F0A3DFD11254DD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlEQquQACgkQNak7dOguQgm3cgEAjkX54OK6NVSFBHwhCS9qcAx0
/kxKAUG7I00cOY1yvJ0BAJUZl1cCJ/KYCWem6Kmp9BGQwnTaLERungkPdBDDou9p
=pokA
-----END PGP SIGNATURE-----

--------------enig578BA749E7F0A3DFD11254DD--

