Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP1cp-0004VJ-4g
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 06:20:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34677)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jP1cm-0004RI-A6
 for grub-devel@gnu.org; Thu, 16 Apr 2020 06:20:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jP1cl-0001Qh-Ab
 for grub-devel@gnu.org; Thu, 16 Apr 2020 06:20:00 -0400
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:54373)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jP1cl-0001QU-0q
 for grub-devel@gnu.org; Thu, 16 Apr 2020 06:19:59 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 1D1586DC;
 Thu, 16 Apr 2020 06:19:58 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Thu, 16 Apr 2020 06:19:58 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:mime-version:content-type; s=fm3;
 bh=NmTst5Cin4a+/9RCbsWy5AgjCjeLodTl/e6T9oFgQp4=; b=BYBTGMjWhIDk
 2hZCFI/ya1ws+CiovidJop6Ekvwc8mI+o2BDGH1eMS3gLqYmyYC3e0mYDwzKNzzX
 E1deNy89I9eOYMP9Abo6vhObpU++E27V4w8O2Y5RUw7BwUSXZbILzL1IKsRnSGnt
 Oh07OVTNfTYxi16KT7k5y7LG95vqQTSl4rvWkViLRp6K/63BN7iJ1X4v/awCdJ2h
 44+dfsMl7S33GdOR7LySRqYHZlZqxuy9i4T9NjdYNjzJ7tk2hePuTl6lu5+8z+Ve
 hR7ZhI0zV7UccHLAdgX/kmZtSaGhaBwIdy2szgnpBKTuWrEdFNjgggl1WBH+tB2t
 MVl3aOww7A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:message-id
 :mime-version:subject:to:x-me-proxy:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm2; bh=NmTst5Cin4a+/9RCbsWy5AgjCjeLo
 dTl/e6T9oFgQp4=; b=2lITV9u2DNNwvi2T1DVfFGpqRkKNTmsGkgj0wjlHOqKV8
 FcZTpmAoGt1c7xvVLPyZmd91xgODScJxCYpoS7nhPRyxubXOldtZuR7EXQSRwQl0
 V/4CqDueRllD2i7cIGsJ7VfYpnxt26T01884S1Q+vIAqP/ZNSU2xVgv14B+H5Kcg
 a73gy6UstiTI1i5J4Yx1rG3gO0PMONsRcFbGWL5vEFzWWGeM2YCccaqEJjrBGSdp
 QVXOn7mkTpi55ka4i0aJYen5BubAJPASpjLaJeFtFo2GTooXFB+AT8csNNUmwKFa
 Z+Ny1RlQ19h/glCIa4ZHrw12WAhJm/WQqTsAkYctA==
X-ME-Sender: <xms:TTGYXpd4BEH8XQfdQHaXBAUtH4PLemx3KZ0dJs0JWr-srj_3F-G5kQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrfeehgddvjecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkgggtugesghdtreertddtvdenucfhrhhomheprfgrthhrihgtkhcu
 ufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeejkedrheehrdduke
 efrdejieenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhlfhhrohhm
 pehpshesphhkshdrihhm
X-ME-Proxy: <xmx:TTGYXgJh17-ej4UsFfoQfFnOaAxdql_5HARZwfrD7SUQFyEdBXZBiw>
 <xmx:TTGYXv2HbPu2tVfktrvPeCJxBRuCjEhcxceQUhmYiJ1pxxqPBxs4nQ>
 <xmx:TTGYXmrnPEFR-IyW0nI5jylfV0y8Md2UZ9Q6hZFkXswO0iPvI4Y7lw>
 <xmx:TTGYXjXmJjfXAxDIA5CbPR1tZoW4UGcBmNbQ7HLmB4wbneELxdnnxw>
Received: from vm-mail.pks.im (x4e37b74c.dyn.telefonica.de [78.55.183.76])
 by mail.messagingengine.com (Postfix) with ESMTPA id 41B3F3280067;
 Thu, 16 Apr 2020 06:19:57 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id f2e38302
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 16 Apr 2020 10:19:56 +0000 (UTC)
Date: Thu, 16 Apr 2020 12:19:55 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH] luks2: Improve error reporting when decrypting/verifying key
Message-ID: <af9432230fb85ee7c3b12b6115f860eaa1b16485.1587032245.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="VbJkn9YxBvnuCH5J"
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.24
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
X-List-Received-Date: Thu, 16 Apr 2020 10:20:01 -0000


--VbJkn9YxBvnuCH5J
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

While we already set up error messages in both `luks2_verify_key()` and
`luks2_decrypt_key()`, we do not ever print them. This makes it really
hard to discover why a given key actually failed to decrypt a disk.

Improve this by including the error message in the user-visible output.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 65c4f0aac..a48bddf5d 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -487,7 +487,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
   ret =3D grub_disk_read (disk, 0, k->area.offset, k->area.size, split_key=
);
   if (ret)
     {
-      grub_dprintf ("luks2", "Read error: %s\n", grub_errmsg);
+      grub_error (GRUB_ERR_IO, "Read error: %s\n", grub_errmsg);
       goto err;
     }
=20
@@ -610,14 +610,16 @@ luks2_recover_key (grub_disk_t disk,
 			       (const grub_uint8_t *) passphrase, grub_strlen (passphrase));
       if (ret)
 	{
-	  grub_dprintf ("luks2", "Decryption with keyslot %"PRIuGRUB_SIZE" failed=
\n", i);
+	  grub_dprintf ("luks2", "Decryption with keyslot %"PRIuGRUB_SIZE" failed=
: %s\n",
+			i, grub_errmsg);
 	  continue;
 	}
=20
       ret =3D luks2_verify_key (&digest, candidate_key, keyslot.key_size);
       if (ret)
 	{
-	  grub_dprintf ("luks2", "Could not open keyslot %"PRIuGRUB_SIZE"\n", i);
+	  grub_dprintf ("luks2", "Could not open keyslot %"PRIuGRUB_SIZE": %s\n",
+			i, grub_errmsg);
 	  continue;
 	}
=20
--=20
2.26.1


--VbJkn9YxBvnuCH5J
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl6YMUoACgkQVbJhu7ck
PpSRXA/7B58gvB3r3KJO+U9+p2nvy08N5TzHXrrI4rexqEyfucUvtyx6Nr9YiTam
w7wT61O/dS4wo2bxnNCxZWsWYcEMdh3IEzrk06gisXJA8QqOSlVyHvxM/L9orMWW
AWehe/J5XCFYx1c74pCaTUuzdjeUA61u/6Gq5LhvHLEIYl3tTOfJ9YxtaT4sh0uv
Gg46nrET4vSTR07kcWKt5FN3skimgrIWifF1s4ggOlP9NE7xV/WELdIzvdvfaPP3
xWsKxWKpu6KyEGqPA12jyUpQFipEpV6Ey0dKimCdh/qj8n0KXmfnvUHRExItU4z7
cGDWRuHKsE9FVbvC/ItDyWaTK10ctf0Uvr+qq3xIr78sFeB/xmGoN+jy3uLC5xAg
cRx9zhtg4JIG4TMqEB8yikTFOMMguVaRhja48FiRsPa2PGggnchkZIgbigN7w1qe
WmqFPpg55Qt9aEqXsbGKPM6omYp2TOglU/jvgHgCbDNIYsTvNdbXF9x10p9e3rcu
iX5+YJIGttTz4a6KRHGcEmDDWM1xMyp1QYidG7CNdjPudxc32KCnpGTZCUHHT4cN
HCqskPRCwoFRNqakDHFZrb3jeeHFcezdlaWuZ4LPLyZDNx3K9Nc9ePB5yZtdWFFC
BQsLnVL45UVRk//i0RaibTvxvD96u8XMtpUHDnRNTVOyd3rae/o=
=wl6c
-----END PGP SIGNATURE-----

--VbJkn9YxBvnuCH5J--

