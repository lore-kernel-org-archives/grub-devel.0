Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hp61b-0000vM-Re
	for mharc-grub-devel@gnu.org; Sun, 21 Jul 2019 03:12:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40632)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <ionic@ionic.de>) id 1hp61Z-0000vF-9g
 for grub-devel@gnu.org; Sun, 21 Jul 2019 03:12:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ionic@ionic.de>) id 1hp61Y-0003iU-7H
 for grub-devel@gnu.org; Sun, 21 Jul 2019 03:12:49 -0400
Received: from ionic.de ([87.98.244.45]:46985 helo=mail.ionic.de)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <ionic@ionic.de>) id 1hp61X-0003eB-LW
 for grub-devel@gnu.org; Sun, 21 Jul 2019 03:12:48 -0400
Received: from [10.20.48.7] (178.162.222.163.adsl.inet-telecom.org
 [178.162.222.163])
 by mail.ionic.de (Postfix) with ESMTPSA id 548784F003A2;
 Sun, 21 Jul 2019 07:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=ionic.de; s=default;
 t=1563693161; bh=890Oj/9sR8YoBTfN0jl2nJvX3j8SGgdrUpIeBeh58Hc=;
 h=To:References:From:Subject:Date:In-Reply-To:From;
 b=vKKL3QzkbzseUNZUjcQkAdvXJJP6cVJUeDgJkXowHoTVlDwbF9wrWwg/P4MNOCQph
 xboN7kHdvv1Z1OB2ACSCa1j3UqruwtFtwhyYBNK4IPGlkT3eXfRuXUfWiME0YrgCBq
 I4eSUqI2rjWVvqIRSsXe8YFCWZyRg10TDKl2pE9A=
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Didier Spaier <didier@slint.fr>
References: <e43136bc-7d95-70d8-0dd8-47f0d4230887@slint.fr>
From: Mihai Moldovan <ionic@ionic.de>
Openpgp: preference=signencrypt
Autocrypt: addr=ionic@ionic.de; prefer-encrypt=mutual; keydata=
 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
Subject: Re: Windows versions identification needs an update in osdect.cfg
Message-ID: <59c208a7-2360-f1a5-a951-cbb5bb447f23@ionic.de>
Date: Sun, 21 Jul 2019 09:12:37 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
 Thunderbird/60.7.2
MIME-Version: 1.0
In-Reply-To: <e43136bc-7d95-70d8-0dd8-47f0d4230887@slint.fr>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="78hR8dU1AEAmsDPg91yppnODvS5dxyTU3"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 87.98.244.45
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Jul 2019 07:12:50 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--78hR8dU1AEAmsDPg91yppnODvS5dxyTU3
Content-Type: multipart/mixed; boundary="nJj2ufNyjU1MVYzSvLko6qCayswJ8MXaT";
 protected-headers="v1"
From: Mihai Moldovan <ionic@ionic.de>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Didier Spaier <didier@slint.fr>
Message-ID: <59c208a7-2360-f1a5-a951-cbb5bb447f23@ionic.de>
Subject: Re: Windows versions identification needs an update in osdect.cfg
References: <e43136bc-7d95-70d8-0dd8-47f0d4230887@slint.fr>
In-Reply-To: <e43136bc-7d95-70d8-0dd8-47f0d4230887@slint.fr>

--nJj2ufNyjU1MVYzSvLko6qCayswJ8MXaT
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

* On 7/12/19 12:27 AM, Didier Spaier wrote:
> didier[/data/GitHub/grub]$ grep Windows docs/osdetect.cfg
> 	menuentry "Windows Vista bootmgr (on $device)" $device {
> 	menuentry "Windows NT/2000/XP loader (on $device)" $device {
> 	menuentry "Windows 98/ME (on $device)" $device {
>=20
> Could this file be updated for Windows 7,8,8.1,10?

The Vista bootmgr entry should be good for all versions up to 10 currentl=
y. But...


> If this is a wrong list for such a request, where should I post it?

Well, probably not wrong, but osdetect.cfg looks pretty much unused. It's=
 not
installed by default, so in reality it should be just dropped I guess.

grub is using os-prober for OS detection nowadays and that handles the me=
ntioned
Windows versions just fine (and creates a generic label, e.g., "Windows B=
oot
Manager (on ...)"). See util/grub.d/30_os-prober.in.



Mihai


--nJj2ufNyjU1MVYzSvLko6qCayswJ8MXaT--

--78hR8dU1AEAmsDPg91yppnODvS5dxyTU3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Comment: Using GnuPG with Thunderbird - https://www.enigmail.net/

iQIzBAEBCgAdFiEEbhHQj3UzgcdE8cg8H9Yu2W4lOocFAl00EGUACgkQH9Yu2W4l
Ood99Q//ZW+yoqqaNADvCYiRKDvw/yeUa+8ztI81H39clPJBgvleasVih38ttIR3
g2YSmQTkTcB+22DlDZTKAXwhie9MXb9Yv7bOyZ37VpufRuw4nI86YFuw9MBDMGDK
aA7gH2V6+J6D8OHZbgYEZGhp434rRTvxS84XN6yCsTM4b8aHFz9o3vT++j+wLvNS
ywiVQH2B9b+WXivPyQ1XgCE+Yp7XKo8PH6W7o9uJF+CVWVa/GjafxaCjy85QdCZh
etmVmJzVpTzATaPLvtH1gCFulZpt2eTxWe2KiRYbtLZp1gGIputJ1295TRoO4xDI
JHnbboXcKKoVBT6JK2L7AbQHvbaKSXB2TVm5VFMHMjv7ApL/M2UnWA0cwhb5FKLH
Jm7Sbx0IxD68zbLzYdOI3C4F/VvchnJxsTVIvg2HQEaZhFelC4PGEAbikAQJV3Cb
DfOI5qUGcgIFDbSAuizbXJrYfEDh2bdXzcz1hQdMoUOBVAD/ngpfqn6dd49NUXj6
rgFG43Klr93sCfuetsNAx5EAvaBdCUlZTgoIvgxYOm1/y2TvQPABjMpCvQ6ZA+Gz
iRDi3G7zDZ/6tmXpIWLCSnd9hSbSPZmz8OyQB1xscR+9twE3aWCbOXBXk8RTF7IP
vKKMsPGl7u1OJbfhVEsEPzFqw1HHdq39KzaVGBKMD3cE2CUEwIc=
=RAUM
-----END PGP SIGNATURE-----

--78hR8dU1AEAmsDPg91yppnODvS5dxyTU3--

