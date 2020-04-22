Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRGTp-0004rk-LM
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2020 10:36:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38378)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <eschwartz@archlinux.org>) id 1jRGTn-0004rc-M0
 for grub-devel@gnu.org; Wed, 22 Apr 2020 10:35:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <eschwartz@archlinux.org>) id 1jRGTm-0004Zq-DO
 for grub-devel@gnu.org; Wed, 22 Apr 2020 10:35:59 -0400
Received: from orion.archlinux.org ([88.198.91.70]:45484)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1jRGTl-0004Lw-K0
 for grub-devel@gnu.org; Wed, 22 Apr 2020 10:35:58 -0400
Received: from orion.archlinux.org (localhost [127.0.0.1])
 by orion.archlinux.org (Postfix) with ESMTP id D042D1B2A4C632
 for <grub-devel@gnu.org>; Wed, 22 Apr 2020 14:35:50 +0000 (UTC)
Received: from [192.168.1.70] (108-200-163-197.lightspeed.bcvloh.sbcglobal.net
 [108.200.163.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: eschwartz)
 by orion.archlinux.org (Postfix) with ESMTPSA id 7D5731B2A4C631
 for <grub-devel@gnu.org>; Wed, 22 Apr 2020 14:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=archlinux.org;
 s=orion; t=1587566150;
 bh=2hVJlyy3fQXNwO1XJ7o7RsTYA7hKiBlPLG5/8nY+/oA=;
 h=Subject:To:References:From:Date:In-Reply-To;
 b=mzcawZ3aRtoaf6CEaFdC8MiXLjT15qXIXQ84baRBkO4mGHyTRMARqWI8c60xYrRU5
 /GPhLbDbV/Y4dYftNjbtRsEXKi0PsvrTRtdJBzkm6HtwpIuaPc1KV9SvqCpv8Y4Ej+
 FKJn/2sWDi2cuEX8E/YoQgES8P+2A4Iqq6h/CfhPw0q4L9XiB83tfUdm0WdNdK4k/u
 Sv1PLlHPIRmoXxqfTIuCnMIFo02ROruS4olZbU6gMOSgQUj+YhZr4PvFONJ4U5x2k+
 j7/qhD1j7zfTOA89YcYalQu+xc98CQesK8b4Kg0tyPIRAoOawnT6V1/QvXnZd0AdpW
 1hqZux5aqMeOcQsvPWz6tfTtOfNvl07MjpwhM1/bh0D1VgmdqjTfhWOpdP6ncTJcH9
 OvdiOl/+F046LlJoMr4Bc6iY9Chfk4GAc47eWtIWoBxTcnYvGIx1q3X/TAUXCugaz6
 ca7aZqqabZ4JDnOgPO/yNO08FL84rddTU/O7PSBxkh9P9z+0Cq7ZDNJm++0BEqpBDp
 e4EgTgfStDV8ebxfjeS8LGR/cAE3m82kcHeAdAzAv1STOa9fCctDsD/MplduEam6Tn
 7RlF2vLCzDZCmlIMgtq2BXPk7m5qCmZFL6oz/80YW9Ae+rMAUozre56peLRmnalVSV
 obSciAqsxiVPdeMAfgFfPacM=
Subject: Re: 119 grub commands not documented in grub.texi
To: grub-devel@gnu.org
References: <20200418125312.2c32c52c@infty.fritz.box>
 <20200422101031.axc2drbjtuuwupks@tomti.i.net-space.pl>
From: Eli Schwartz <eschwartz@archlinux.org>
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <674bd9d0-ec70-a1ac-bfab-05482ebb64be@archlinux.org>
Date: Wed, 22 Apr 2020 10:35:45 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20200422101031.axc2drbjtuuwupks@tomti.i.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="hKloxVMYUsgZG2huxwUgx5B94hWvbz8A3"
Received-SPF: pass client-ip=88.198.91.70;
 envelope-from=eschwartz@archlinux.org; helo=orion.archlinux.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/22 10:35:53
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Received-From: 88.198.91.70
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
X-List-Received-Date: Wed, 22 Apr 2020 14:36:00 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--hKloxVMYUsgZG2huxwUgx5B94hWvbz8A3
Content-Type: multipart/mixed; boundary="nSwNiqTNL0wPAs3zsO5JsAKMyuGq1UKna"

--nSwNiqTNL0wPAs3zsO5JsAKMyuGq1UKna
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 4/22/20 6:10 AM, Daniel Kiper wrote:
>> If you want me to, I can submit a patch for the check-commands.py
>=20
> I cannot find check-commands.py, anyway...
>=20
>> script to autogenerate a list of undocumented commands which should be=

>> documented which can then be auto-included in grub.texi and appear in
>> the generated 'grub.info'. This would give a reader of the grub manual=

>> at least the knowledge that those command actually exist, and could be=

>> coupled with a call for help documenting those commands right inside
>> grub.texi itself.
>=20
> That would be perfect. Especially if it appears in 2.06 release.
>=20
> Thank you for doing this work!

I believe the suggestion is to add the new program check-commands.py
provided at the end of the previous message, AND make it autogenerate a
grub.texi stub listing "not-yet-documented commands".

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--nSwNiqTNL0wPAs3zsO5JsAKMyuGq1UKna--

--hKloxVMYUsgZG2huxwUgx5B94hWvbz8A3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvSewel70XCra9w4EhIGKaBmvSpsFAl6gVkIACgkQhIGKaBmv
SptYTg/+PH+GE5EtoLsmdv0uaWvM+hf5SIbBrDVlVNmYtJRXYygVr1BnrlHx3B6+
fQbY95s3lWb0kO2BaTDIOfBO2z6Nr6RWMqltnJjrNmw/bl13KUmTOQulGa+CJNtr
b+zZCkq8PDO9/47oVVYnQLT82efiEDsXnFXyYTDQl7rXI9CYUwHCFseiivy5mM7l
J1Kg1A15GsZA7q5/388DhrwSDNwQXyQbcC/WSR2tG8jmepIOVTcaKMbdmYIcxcJ2
gqhTKjT4VN8bY9VRSpJsEM4QVoVz8oBa/kLLhQ5zmwgZ3VsXmWGA4l55lf4fjRXi
PxCcVI5PJWHzNOAm9l3RvBP055K6+IeEODKDsD0I+RCKLZub9P5yXml35ant+q4v
GaivoRqMcB0G4a9EKDd+KoCjLr8ZkiOeQSFRNEQx2v/OJoh4N3qoV5Kh6cNo9ijW
WVcMrSLzl9AieMSAiOHPu3HUFXuvCI+DMbuGPai495HJkcL99YxJEbpxVYkrZuic
qLhwNDg2p/aAagG8Pr1EMACrGKrY5tIhRan5DjXrLWxQztKZt9WuZBUbei4Te57D
04gzQD1T9H798n6xOxLDWPIqW38lT1Zhvsd7Kn31csIm7L9eTTyt8t5kO9/XtXFr
gXAeb8ABoZ7JoKrzGb7tU6VoKk4wFPA3GXByw+vVtzahw2PExoGJAjMEAQEKAB0W
IQRgQRMEwJ02YoNA7v/OsWfvtXIr1gUCXqBWQgAKCRDOsWfvtXIr1iXvD/932gx8
SYnDgsINxxfs/v56l/EI9+iEmJZwNJmDAfhi9o3xSzDwxt5p1uCCsdM6VdsFFvuu
JmAQQu00Bx93L5AxK0+ztimd5clZq2QCNGYxpqPVQ/4crYTj3EUWvBYRY4eR+UrI
oWoaLHBcZ3A96565aeSYV3yVspo3+72iEIv3cwdzpqLVIoFustFFhCWn2f7ifYxk
2TwML76T+p2ZZuhLnorWs1mlp3copXb67MBtQD0j+fYWaqpXwjID+IMsJyeYAXWX
pSAsCAIvwg1PuUyZm9aPB5B/Z+p2d3gwj7hloK3zzycLzAOam7fQRxLM9Xm7qZeH
SVFExXODhgiw7c6RxTC8z7tpkdV4oiVx8cAbGDpxZyQeD/QxfiFDUDIiL/szAy67
l/nzyM1bklVQ6mciu9fcbr4dLv2ZfrQWvvEjKo4qS7YestbbSERhp8JQeHgAXdV3
1hKOCZofcfwgcurdZ0hxbgZXSY+K/fR5IpOz6f1kB2VsmmT5bBvhr7AuEd8j2HIV
GMg7TrLOmDFb/g08Oc/muEzE4rcf/aLYkWtmjetxt6NOX6Fl/482DU1UobJGkmP6
qn0WPR8R1/F0zWkVNltAYK8F09sdTHs9EWGeZtbABee/YqLwR8KThKmcJtvEFmWi
XP1qapKHVgHKHed7mjQ/HXzhMrKfVAJgHPJi2g==
=Y6p0
-----END PGP SIGNATURE-----

--hKloxVMYUsgZG2huxwUgx5B94hWvbz8A3--

