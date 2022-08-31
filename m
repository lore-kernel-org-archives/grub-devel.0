Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTMBx-00066e-DC
	for mharc-grub-devel@gnu.org; Wed, 31 Aug 2022 07:47:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51436)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ionic@ionic.de>) id 1oTMBj-00065m-MT
 for grub-devel@gnu.org; Wed, 31 Aug 2022 07:47:20 -0400
Received: from ionic.de ([145.239.234.145]:52101 helo=mail.ionic.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ionic@ionic.de>) id 1oTMBf-0005Nc-JY
 for grub-devel@gnu.org; Wed, 31 Aug 2022 07:47:18 -0400
Authentication-Results: root24.eu; spf=softfail (domain owner 
 discourages use of this host) smtp.mailfrom=ionic.de 
 (client-ip=178.162.222.165; helo=178.162.222.165.adsl.inet-telecom.org; 
 envelope-from=ionic@ionic.de; receiver=<UNKNOWN>)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ionic.de; s=default;
 t=1661946422; bh=9VbhDKMWZinaxPe1lzKzxZlR4fSq9O7MbiMibYS8t/w=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=dqYmTe6kUsCLLy5xxE52BFweblyWjxGlLlRfGLBgZRDkHkgErDZMX+myytvrnbyDv
 sOdjG4Gd6PtxJ878uKODiJkh5Gx07ltapITND9R/s5RjIeqeLGZP9qi4uPdcTW/pRZ
 aM1+VA58meT6c5smQsXaFRUt/luTDfLeD5VMRr3g=
Received: from [172.22.111.213] (178.162.222.165.adsl.inet-telecom.org
 [178.162.222.165])
 by mail.ionic.de (Postfix) with ESMTPSA id BE86D1480E13
 for <grub-devel@gnu.org>; Wed, 31 Aug 2022 13:47:02 +0200 (CEST)
Message-ID: <1fb7e5fd-f375-b7f5-b4c6-5a17401181e7@ionic.de>
Date: Wed, 31 Aug 2022 13:47:01 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
Content-Language: en-US
To: grub-devel@gnu.org
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
From: Mihai Moldovan <ionic@ionic.de>
In-Reply-To: <jlgtu5tbi6e.fsf@redhat.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------8GNe0WUy8dxvlPBDgl0SVqx2"
Received-SPF: pass client-ip=145.239.234.145; envelope-from=ionic@ionic.de;
 helo=mail.ionic.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 31 Aug 2022 11:47:29 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------8GNe0WUy8dxvlPBDgl0SVqx2
Content-Type: multipart/mixed; boundary="------------b0kLW2hAaEppfXq9763yL4bD";
 protected-headers="v1"
From: Mihai Moldovan <ionic@ionic.de>
To: grub-devel@gnu.org
Message-ID: <1fb7e5fd-f375-b7f5-b4c6-5a17401181e7@ionic.de>
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
In-Reply-To: <jlgtu5tbi6e.fsf@redhat.com>

--------------b0kLW2hAaEppfXq9763yL4bD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

* On 8/30/22 22:16, Robbie Harwood wrote:
> Philip M=C3=BCller <philm@manjaro.org> writes:
>
>>> What would be the best approach with older installations of grub via
>>> grub-install not having to reinstall grub to MBR as some users don't
>>> even know on how to install grub properly as that job a graphical
>>> installer does.
>=20
> Why doesn't grub on the MBR get updated when you install a new grub
> package?  That seems like the real issue here - what am I missing?
>=20
> Regardless, if we can't count on fwsetup being updated, then I think we=

> need to go back to the original version of my patch which doesn't have
> --is-supported.

I am not denying that implementing backwards-compatibility is in order as=
 part
of this report, but I would also like to point out Robbie's initial, very=
 valid
point, which has so far been mostly ignored or put aside with a weird "th=
at's a
job a graphical installer does" argument.

It is not. It should not be that way.

Archlinux and Gentoo are the only two Linux-based distributions I know of=
 that
do not re-install grub (both to the boot directory and MBR, ESP or whatev=
er
other thing systems are using) on package upgrades.

For Gentoo, at least, this is on purpose. It is *expected* for users to d=
o that
manually when they see an upgrade to grub. Unfortunately, the documentati=
on is
only mentioning the initial deployment and forgets about upgrade paths, s=
o my
initial assumption that it was properly documented is incorrect. I probab=
ly
should make a note to fix this in the wiki pages and handbook.

All other Linux-based distributions and derivatives I know of - may that =
be
Debian-based, RH-based or *SuSE-based (though I lack experience with more=
 exotic
ones, like Slackware, Mandriva, NixOS, ...) go a long way to make sure th=
at grub
is automatically updated on every package upgrade by virtue of additional=
,
rather complex scripts that try to detect where it was installed to previ=
ously
and, importantly, to synchronize that up - both in the boot partition as =
well as
its core image loader, where ever that might be. Otherwise, upgrading the=
 grub
package serves no useful purpose, since users will never see any changes.=


A boot loader is not meant to be installed once "by a graphical installer=
" and
then stuck on that version. I can already smell "never change a running s=
ystem"
and "I don't care for new features", but you should care for bug fixes,
especially security-related ones. Archlinux users seem to be missing out =
on
that, unless they take manual steps, and from the report it seems like mo=
st of
them are not even aware that they should be updating grub manually, which=
 either
indicates improper education and documentation in case it is really MEANT=
 to be
a manual-only process, or a bug in Archlinux' binary grub package.

I would call that an Archlinux bug, especially with all that echo.



Mihai

--------------b0kLW2hAaEppfXq9763yL4bD--

--------------8GNe0WUy8dxvlPBDgl0SVqx2
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEbhHQj3UzgcdE8cg8H9Yu2W4lOocFAmMPSjUFAwAAAAAACgkQH9Yu2W4lOodL
oBAA2930PQPSBv2fIfw9sIAZWpCnTt3Qdx9z5YDZAjcCeGp26ZWIsIgdLeFP471QsW4NJkGHnVWi
cDrrSg/aGEqUhYglz/lCfLUQg7sZPLc4jW8XrlKn1bcjs58D0KgS+lYY1aBI4y5kX6bQq0hCRAMZ
RwzTQxEKNcQUuSmUSSyhyWBkHDX9LBg7PGGobAk4iscdO3q+jEOGgH8ExJc6KNHJJL8thTA7iK6N
gVTWJn/HG+Jb4MWZy7hIfpX62BV0k4iojaIpg+NFFv71ke8b9SViMrgFaIGvTx5AkJ/N1vAya3/b
Wx0m9rnFNl7PKE2mpYDwUtT2lw6KwRenRNIpqoAczFtxH3408UimBhplxvFOLvHQ3dTtblwcVI9B
njKzQssHxJwtMQe4KJItUFa2NDHGa4qingEcZUtidoCAfEkN1YOolt8zZJ7T/NcH3P3u3HA2UcpV
tgsDORyhpj5a6W0meYAdak34CFNsXRByQJV11SHxUY7dybNyV9JZ5aUhW1c4VpDg9RbsqCXECyyy
+Hk7gkW6yuIK5Bd28y2nyiS3hohnW3yQbStSkVpwEoquPxQ/bkK9ROw+NeEngh/Uw/XKNgjzs1Kz
JboEV6uoF/UGgGXrinm8JNlLfybW/ADLZtIk0XfHfBb+KDT8cOCNAaJIV58t+2qDsjekKxKSUpWS
NxU=
=W/jO
-----END PGP SIGNATURE-----

--------------8GNe0WUy8dxvlPBDgl0SVqx2--

