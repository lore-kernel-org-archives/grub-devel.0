Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TPIeZ-0005gw-VZ
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2012 15:54:43 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56911)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TPIeX-0005gb-CK
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:54:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TPIeW-0002yv-Cu
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:54:41 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:38435)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TPIeW-0002yb-7G
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:54:40 -0400
Received: by mail-wg0-f49.google.com with SMTP id gg4so463726wgb.30
	for <grub-devel@gnu.org>; Fri, 19 Oct 2012 12:54:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=gw4M7CIHJvkqNFlc/EN3/Gjrp63j2toJonEkuosFRhk=;
	b=n+v6NRIb2B5fiCn71pc4z8xbKP5yfuHWVBXHxOOix76bys5JWnS8oEr/myLWCM1atk
	SR6iw7pBvMmdF/X0gHNY/d5JlwDtvP9H2qO43VVVIo4XRpUaZg2t63pcOoVCVVmp+yGV
	I5eZL9WExv1jrA03qU5MHaXggKVjPoO0Hix1ooVFQJGcSDal+LESgX7RRY+hUx5dMgte
	KzGPlaDfDfF0d9kl+dhWP2IXZQmCdRqHdKP7Dx838Cgr7GNPjoWsFIwvj8uabi5eQcg0
	2fsrlpPLZG6IKegpupVnDaCp1zCbRSNtO8njaP7LhPFZOWVlcpdJ8jsww+bl9E0mkATS
	YWiQ==
Received: by 10.180.93.8 with SMTP id cq8mr5336085wib.16.1350676479207;
	Fri, 19 Oct 2012 12:54:39 -0700 (PDT)
Received: from debian.x201.phnet (18-108.78-83.cust.bluewin.ch. [83.78.108.18])
	by mx.google.com with ESMTPS id ay10sm5226776wib.2.2012.10.19.12.54.35
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 19 Oct 2012 12:54:37 -0700 (PDT)
Message-ID: <5081AFF7.7010309@gmail.com>
Date: Fri, 19 Oct 2012 21:54:31 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.7) Gecko/20120922 Icedove/10.0.7
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: GRUB port for ARMv7-A U-Boot
References: <5081a0af.21b4340a.1059.ffffb383SMTPIN_ADDED@mx.google.com>
	<CAH+uV=y5JtnopfyW4rPRPyNEK1Pu+Q4ohHtnmC5Kefr9tV7EKw@mail.gmail.com>
	<5081A6BD.3090700@gmail.com>
	<CAH+uV=ww4=xvGnVREJE153yz0sZYzt_55c8aGthnmGORyg5+nQ@mail.gmail.com>
In-Reply-To: <CAH+uV=ww4=xvGnVREJE153yz0sZYzt_55c8aGthnmGORyg5+nQ@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig692863D883412120ADCED8D1"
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
X-List-Received-Date: Fri, 19 Oct 2012 19:54:42 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig692863D883412120ADCED8D1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 19.10.2012 21:49, Adam Hunston wrote:

> I did state I was lost when it came to various licenses,


Then please avoid statements which may mislead others into breaking
licenses.

> and ARM was
> generic in my question as grub is a unified bootloader, so the differen=
t
> ARM versions on devices was implied intrinsically.
>=20

Some platform-specific code is necessary for every platform. You need to
port to every platform you want GRUB to work on. You can't just "port to
all ARMs".

> As you are interested in specificity, the device I am working on as a
> testbed has the following specifications:
>=20

This is just CPU specs which are useless to determine platform.
--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig692863D883412120ADCED8D1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlCBr/gACgkQNak7dOguQgktmQD/ZzS4xSN/MhjSU0dikFpX/O38
jwyA5AjJMWk0U2i2SV4A/37aCPXvtBLQirvSpgBJYMWFRIZyl45bagRrAy1Oenq7
=53nD
-----END PGP SIGNATURE-----

--------------enig692863D883412120ADCED8D1--

