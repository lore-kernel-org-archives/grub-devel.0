Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kd4q6-0007tE-TE
	for mharc-grub-devel@gnu.org; Tue, 09 Sep 2008 11:09:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kd4q5-0007rk-DL
	for grub-devel@gnu.org; Tue, 09 Sep 2008 11:09:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kd4q1-0007pp-Jl
	for grub-devel@gnu.org; Tue, 09 Sep 2008 11:09:09 -0400
Received: from [199.232.76.173] (port=59728 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kd4q1-0007pf-FM
	for grub-devel@gnu.org; Tue, 09 Sep 2008 11:09:05 -0400
Received: from mail-gx0-f12.google.com ([209.85.217.12]:51143)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1Kd4pz-0004Li-Qa
	for grub-devel@gnu.org; Tue, 09 Sep 2008 11:09:04 -0400
Received: by gxk5 with SMTP id 5so10522333gxk.18
	for <grub-devel@gnu.org>; Tue, 09 Sep 2008 08:09:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=seG6Ct+YXp0aHQzb9VOl2zn4u8+gXALP2J/kZKVHtCE=;
	b=Srg211qu6rguHD99KXrkK4CPTGiuMA106jCjaypTx8WJnf1VTyMTKqPQeCLjpnYedv
	S5Kpth2qNvn6i5doBP6mTAyDVBsKh/iexkQG8DFzqlMawNB5ZGdIkPLAVjrA9z9D2gd6
	9dkZG7iMzCAS7+0NH/w5+s6nJ0tQ6ZZpddfrQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=vS4HBjdgh1mdEsdEz+3yrgnWBXVEaDptWL3tK0KfP3H72haCm3A4lBFIB9/jJaAupF
	/n9p9k3PKTbgdgOvrBmpxAqwJgBYrUOAwtsbZMUx/4l/KSs/Ls1nxvsYFiCfgvY9ig0c
	FpV2SkHUy8tZm4pBkKnz7zvOcTKDlNZZnY4Co=
Received: by 10.67.87.6 with SMTP id p6mr5442914ugl.14.1220972941358;
	Tue, 09 Sep 2008 08:09:01 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id m4sm2716387ugc.4.2008.09.09.08.08.59
	(version=SSLv3 cipher=RC4-MD5); Tue, 09 Sep 2008 08:09:00 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1220972513.4222.21.camel@fz.local>
References: <BAY118-W185261A2D7559216397150DB540@phx.gbl>
	<200809090031.00315.Chris.Knadle@coredump.us>
	<BAY118-W277957CCBF280E7AE3637ADB540@phx.gbl>
	<1220972513.4222.21.camel@fz.local>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-0hQaHXVgOFLvGIGgJF5T"
Date: Tue, 09 Sep 2008 17:09:55 +0200
Message-Id: <1220972995.13372.8.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: RE: grub and root=label=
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
X-List-Received-Date: Tue, 09 Sep 2008 15:09:09 -0000


--=-0hQaHXVgOFLvGIGgJF5T
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El mar, 09-09-2008 a las 17:01 +0200, Felix Zielcke escribi=C3=B3:
> Am Dienstag, den 09.09.2008, 09:55 -0500 schrieb Greg White:
>=20
>=20
> > Yes I am compiling my own kernel.  I am compiling everything I need
> > into the kernel.  The policy (written by the previous admin) is to
> > compile everything in as the kernel runs faster and is more secure.
> > There is no =3Dm in the .config only =3Dy or =3Dn.
>=20
> I don't know how much speed difference there is but security is true if
> you disable support for loading modules.
> On my own dedicated server I always did it like that though.
In order to load modules you have to be root, so don't you think that if
someone gets to the point he would be able to load modules in your
server the battle is already lost?

--=-0hQaHXVgOFLvGIGgJF5T
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASMaRwqSl+Fbdeo72AQKYNhAAjm9bP/11/jsMnk5J2UySwbul/4JbnChE
xMa5fhtaKPc2Hw6gxgptcYgliDuIhskCsvSCdTX3tQaBEXuEnO2sqVU5uCdkeDYb
XxJNu9Kski2iGp5uHryUxqC6/j3BxLJoH+0qNcI3pDe4oYgSBpgcDDQax0et0N+C
xAaEP24oOOFio+vBmMSUIbSUjKYgM5MA4EjDcofmh81sdrtewLD6mVF+tsiGV91z
O+ajzkLP89gYRB3uzwkEmGuEV63/RC32nl4shBisD3JdRaNhU04Lba/a7rJ/1El4
YA8xAyMRYthRv79eXRzTjV2t9sMvv+VRA4zD6yV9OZHTlywN7llJ+g7v8aLIfOFr
Wik3zaXW7b0dwpA6TY7NlHTvb6X32Fky+uTUX6vB4yIq7CQmPUuztAkWzYMkDHuj
MQUZRj9Lcdy/cy8YIrhYzoFeWnFyTMdcjMUk53wuzaOlhPZrfptFfa8hAWiYmhjj
TyGX6E2AbZbrtEQex1kgB8/Nzq4mXlAkqL1eMyDNidxx2Ah2ApK86+8eMMPAnU1f
84z4xHUh30ip9h80P2y4NzTTfPyXqLy6KEEtoXFBoLn9+xh7QDG963xnNUo5kw7x
K+YdkFe2E5IlTNY3M6Ij7mCjWqTig7rUYsvhOTaC4K4BGkJq+aqnrJO+R10DfWbO
6IcBs5esKzs=
=5oiQ
-----END PGP SIGNATURE-----

--=-0hQaHXVgOFLvGIGgJF5T--



