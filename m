Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mG7aS-0006z7-SX
	for mharc-grub-devel@gnu.org; Tue, 17 Aug 2021 18:29:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56616)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1mG7aR-0006xZ-QT
 for grub-devel@gnu.org; Tue, 17 Aug 2021 18:29:35 -0400
Received: from cyberdimension.org ([2001:910:1314:ffff::1]:45416
 helo=gnutoo.cyberdimension.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1mG7aP-0006s5-VD
 for grub-devel@gnu.org; Tue, 17 Aug 2021 18:29:35 -0400
Received: from gnutoo.cyberdimension.org (localhost [127.0.0.1])
 by cyberdimension.org (OpenSMTPD) with ESMTP id 45d5481e;
 Tue, 17 Aug 2021 22:20:33 +0000 (UTC)
Received: from primarylaptop.localdomain (localhost.localdomain [::1])
 by gnutoo.cyberdimension.org (OpenSMTPD) with ESMTP id 41b11d67;
 Tue, 17 Aug 2021 22:20:32 +0000 (UTC)
Date: Wed, 18 Aug 2021 00:30:26 +0200
From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
To: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: v7 for detached headers and key files
Message-ID: <20210818003026.50c526af@primarylaptop.localdomain>
In-Reply-To: <20201210091459.11154-1-GNUtoo@cyberdimension.org>
References: <20201210091459.11154-1-GNUtoo@cyberdimension.org>
X-Mailer: Claws Mail 4.0.0 (GTK+ 3.24.30; i686-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/uTfFWhrsiP5Jlsy6h4Y10MN";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Received-SPF: pass client-ip=2001:910:1314:ffff::1;
 envelope-from=GNUtoo@cyberdimension.org; helo=gnutoo.cyberdimension.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 17 Aug 2021 22:29:36 -0000

--Sig_/uTfFWhrsiP5Jlsy6h4Y10MN
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Hi,

Since the last time where I sent this patch serie (December 2020), GRUB
2.06 is out and many of the security issues have now been fixed, so I
hope it's a good time to ping again for this patch now.

So far all the concerns found in the previous reviews have been
addressed, and no new issues were found in the v7, but it still
needed a more in depth review.

The v7 patch set also still applies on top of master as of today.

Denis.

--Sig_/uTfFWhrsiP5Jlsy6h4Y10MN
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEeC+d2+Nrp/PU3kkGX138wUF34mMFAmEcOIIACgkQX138wUF3
4mPMlA/+IEttRVOHJKROisnC9nZ3vsGMNY18IfPmy74Mbn3PRFiJV1SOGWls8fOe
9DpG0dDIQXio0IJ3yrkCm8V0ZPLuokE/UIEmwcgcsqPq9lZGaQ2cyl1gQK5vG4Lj
WKzwKe0hli3Pno73el9vkHfhFQe+EvZWfIWkv42Pwz87NLqiNaoDCKG9Lky+q1ZU
Lg3HB6twagawGL0+DDw3A7hwutZZc8Z5qJBWb4ibAUj1JaFZ3F9qXsQED26t790w
Y8GtJwQ6Qh8jC6KbkIeQeeKBke28nZebllQ+Wh55vz/qd1WvXThtRc0guVq/Z2Lw
w31v2ajhM3E5iyHLBl9JzZIzA59tO503anPcziXKW4He/DH7aCeTLw+bdrTjj+he
f78O1XnRk4NELVPL4GCJMpTXycfVld/4oQd7VcNE4S2FQfiwA/WckeuqYATuCr/f
s+iXt25H9kQqV1eBGtPStpgUpcd0PDzF61UmP91J4AFirO8OLYxzEVuxX+LUF06c
UCsMFhY/YeipfUtV5dCwF7+jSoIPgoqu6OzsEC41h8dEkzEUvXy8r8D+EasL+ETn
WmKuSK9OuCwEYtobEZ2DWGcMcMyWj629k5nVillNr6a6zIyDFN7JjBHIBY2GnMcQ
eWRRO9WNxKd/gXZZPhQdjoYI0qcxZUzLdXqBoVvqXASKBmC5B9c=
=11ZY
-----END PGP SIGNATURE-----

--Sig_/uTfFWhrsiP5Jlsy6h4Y10MN--

