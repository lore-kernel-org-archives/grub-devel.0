Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WAopB-00073Z-9W
	for mharc-grub-devel@gnu.org; Tue, 04 Feb 2014 17:50:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60711)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WAop5-00071Q-HC
	for grub-devel@gnu.org; Tue, 04 Feb 2014 17:50:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WAop0-0004Ik-7e
	for grub-devel@gnu.org; Tue, 04 Feb 2014 17:50:30 -0500
Received: from mail-qa0-x22c.google.com ([2607:f8b0:400d:c00::22c]:36824)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WAop0-0004Ig-07
	for grub-devel@gnu.org; Tue, 04 Feb 2014 17:50:26 -0500
Received: by mail-qa0-f44.google.com with SMTP id w5so13450454qac.3
	for <grub-devel@gnu.org>; Tue, 04 Feb 2014 14:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:content-type:message-id:mime-version:subject:date:references
	:to:in-reply-to;
	bh=xGMb17QcV37X5aoGDoGRuaPVc65yXUjvWQTkHQqmHOI=;
	b=FYE5H98TXQ3jdBy2pznGqyyeIWUgFjhIkhGHZ5IrImoctdTgFw9RLICkIycQ6j7esD
	i57KQ64ZOiByYv90QAsOUql9HQ6+dnelhyBoWaoWSZsWqWw0zgzLDKcVIXKcr6ovEjvY
	X0RfgD6fcGM8po957pLstB4WjX7fDdsJh1KLetZw77QrgQ+XXUcbI2ShCrhr8e913Z/7
	a35S/qRd9BjetRwzaeWL6qm6pXclth1zegVibfa0+AV3pXroopOt04T0DP6vb+h3h8OP
	dQnZqczZ4TqzIvXkmwp+eUPk1TQLyGBv0Grz35FXtkLNfaOfsXKqp6Cw6GQRibnjVTzg
	+N2w==
X-Received: by 10.224.104.8 with SMTP id m8mr71575637qao.87.1391554224039;
	Tue, 04 Feb 2014 14:50:24 -0800 (PST)
Received: from [10.0.1.107] (c-98-216-17-157.hsd1.nh.comcast.net.
	[98.216.17.157]) by mx.google.com with ESMTPSA id
	k61sm16922268qge.12.2014.02.04.14.50.22 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 04 Feb 2014 14:50:23 -0800 (PST)
From: SevenBits <sevenbitstech@gmail.com>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_242BBC7D-6993-4379-92A0-699A2480A564";
	protocol="application/pgp-signature"; micalg=pgp-sha512
Message-Id: <426CA5ED-DCB9-49D0-AE07-AFA9A86BFFF8@gmail.com>
Mime-Version: 1.0 (Mac OS X Mail 7.1 \(1827\))
Subject: Re: Fix serial output for OpenBSD current
Date: Tue, 4 Feb 2014 17:50:21 -0500
References: <1391338082.19518.4.camel@keks> <52EFCBED.9020007@gmail.com>
	<1391553977.26994.28.camel@keks>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <1391553977.26994.28.camel@keks>
X-Mailer: Apple Mail (2.1827)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22c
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
X-List-Received-Date: Tue, 04 Feb 2014 22:50:36 -0000


--Apple-Mail=_242BBC7D-6993-4379-92A0-699A2480A564
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

On Feb 4, 2014, at 5:46 PM, Markus M=C3=BCller <mmu@grummel.net> wrote:

> Am Montag, den 03.02.2014, 18:03 +0100 schrieb Vladimir
> '=CF=86-coder/phcoder' Serbinenko:
>> On 02.02.2014 11:48, Markus M=C3=BCller wrote:
>>> Hi all,
>>>=20
>>> attached is a patch that fixes serial console output with OpenBSD
>>> current (will be 5.5). Grub uses an old struct for providing the =
kernel
>>> with information about the serial console that is now gone [1]. =
Since
>>> the new way is in OpenBSD since 5.2, even older versions are still
>>> supported with this patch.
>>>=20
>> Could you try this patch instead?
>=20
> Seems to be working fine. I'm getting serial output with all releases
> and custom kernels I've tested before.

I=E2=80=99ve never had any problems either.

>=20
> Regards,
> Markus
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_242BBC7D-6993-4379-92A0-699A2480A564
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP using GPGMail

-----BEGIN PGP SIGNATURE-----
Version: GnuPG/MacGPG2 v2.0.20 (Darwin)
Comment: GPGTools - http://gpgtools.org

iQEcBAEBCgAGBQJS8W6tAAoJEFbRvtGxmFPEUtUIALZO+gWuxbUCL0GfE/Ei1uDT
sDNG1HxiEVnzbc7jfGhnXea+kYB1ypK/NdT70ceAmfhPu0IdnRIDjI3E3uYCs2fV
DDb59t4rqoaVLB6QtkIW9RcueAFW+Qb/ckxpJEcR/mvy1Jvp6rwgBXtFh6X24uPQ
2xauCVkN42GT7anNbxjKb/HfoUAoSemzd3gXq4RhyOlzjMullfeKp1Uc/DQzKCDC
UOlo9IiO5wakaaP64vF1QQ1OiozAbREF7g+NEfvqg2r1om09a+1v0ge8Ezt0nXM3
dNczTAEohMQVp0pm0pdUuLS7Wjb/sPbIl64zshzR+1xPjTyJNVSCTJ0hoju5Z+o=
=pAAu
-----END PGP SIGNATURE-----

--Apple-Mail=_242BBC7D-6993-4379-92A0-699A2480A564--

