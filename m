Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SkgDD-0005yA-Jo
	for mharc-grub-devel@gnu.org; Fri, 29 Jun 2012 14:46:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:57049)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SkgDB-0005xf-6K
	for grub-devel@gnu.org; Fri, 29 Jun 2012 14:46:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SkgD9-0001ws-ED
	for grub-devel@gnu.org; Fri, 29 Jun 2012 14:46:32 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:33630)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SkgD9-0001wa-5E
	for grub-devel@gnu.org; Fri, 29 Jun 2012 14:46:31 -0400
Received: by wgbds1 with SMTP id ds1so2396864wgb.30
	for <grub-devel@gnu.org>; Fri, 29 Jun 2012 11:46:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=3gEkMzM6g8AgFp5oV0cjSR7KGOQBXAQXggjUs4vlAOs=;
	b=MN8kAKQKl7d71uebRiTsAYBYxFIoIykLG/TMX129NHTxoXE2qS+OMgJrnlUWNTGdzX
	0E3HBDEJ++NBMVsxaWz7x/MF1txClu7vcA+RTZHc9vkezb3sNjh3Wjy/D9QJPRAdeq3m
	JA1/P35z4tLJJAUXH9djk3v7KzI3wm8Sh+dUUcfA90D0nMBbVydGNeVc8rAKsVPOtlVT
	63Ipxn6XYcItOiqZaQoto75tXMvcoycI84mnWVPGLGi9YYOWExEgQGV44tnoCO/LkRT9
	vptcdHGnDDZPda11Ul5gfNWjyc9dbwqR80hfic7khv/JPsfn6AwmKAXW+r21LMM0vEnU
	YUIg==
Received: by 10.216.199.167 with SMTP id x39mr1333952wen.148.1340995588618;
	Fri, 29 Jun 2012 11:46:28 -0700 (PDT)
Received: from debian.x201.phnet (105-233.197-178.cust.bluewin.ch.
	[178.197.233.105])
	by mx.google.com with ESMTPS id bc2sm12527219wib.0.2012.06.29.11.46.27
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 29 Jun 2012 11:46:27 -0700 (PDT)
Message-ID: <4FEDF7F1.7080306@gmail.com>
Date: Fri, 29 Jun 2012 20:46:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.5) Gecko/20120624 Icedove/10.0.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Minor documentation issue
References: <4FEDCA96.1030507@gmail.com>
	<CAJ0EP410u3o_9UBFrSY2hPf_extX_Nro8mAb3gZTcbCMGQjYgw@mail.gmail.com>
	<4FEDF5FD.9020706@gmail.com>
In-Reply-To: <4FEDF5FD.9020706@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig35D0420F7238E2CBE95BB6E6"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Fri, 29 Jun 2012 18:46:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig35D0420F7238E2CBE95BB6E6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 29.06.2012 20:37, Bruce Dubbs wrote:

> Mike Gilbert wrote:
>> On Fri, Jun 29, 2012 at 11:32 AM, Bruce Dubbs <bruce.dubbs@gmail.com>
>> wrote:
>>> By the way, the html is not well formed.  There are many missing
>>> </li> tags.
>>
>> HTML 4 and earlier do not require closing tags for <li>.
>=20
> Yes, you are right of course.  They are allowed though.  All my pages
> are xhtml strict, so I'm more used to them being required.
>=20
> I'm a little more interested why some dash (ASCII 0x2d) characters are
> converted to _002d.  In href=3D"#Making-a-GRUB-bootable-CD_002dROM" the=
re
> are 3 dashes that are OK

These ones were originally spaces

 and one converted.
>=20


>   -- Bruce
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig35D0420F7238E2CBE95BB6E6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/t9/EACgkQNak7dOguQgnRkAD/c+e/yNwLWSzAU47g2PCPoZ+p
DzEZ48TxmxzB//3w5EUBAJXiwjQEru2kU8oOYP8ZVPCXAIS7FWd7LsFqkOcTNm87
=zxz5
-----END PGP SIGNATURE-----

--------------enig35D0420F7238E2CBE95BB6E6--

