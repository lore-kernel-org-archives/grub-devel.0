Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k9noK-0002TU-Q4
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2020 07:05:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42808)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1k9noH-0002Ro-3o
 for grub-devel@gnu.org; Sun, 23 Aug 2020 07:05:13 -0400
Received: from new2-smtp.messagingengine.com ([66.111.4.224]:40893)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1k9nmy-0000FW-5Y
 for grub-devel@gnu.org; Sun, 23 Aug 2020 07:05:12 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailnew.nyi.internal (Postfix) with ESMTP id B71E7580316;
 Sun, 23 Aug 2020 07:03:51 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Sun, 23 Aug 2020 07:03:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=0iwm3fU4OO9eu4AJAYiIR1SH2rq
 3+N3spRKm1KZEjdU=; b=CZp7GLhbeR6yl8pbvQagpzk+3jai/ZJhose3pGA0aNH
 yQ22DUFrv+gy4y+aa7OrpDrPrEOBJoFep5RGJOJKYEO006T97L+TBbsov3NqwP1t
 A5LJ+tWXEYwcdCwP73jLU6XSiBS4PlWbOvn+8Lgsx+Y6o1KE/FGhprgr36ccr5qf
 VHjAB8SyWGqbAowKWgTt0FWJ2jILkLWC8tIs3pHtx3/gJGlpCNLjJ5xOh4c/TmcA
 UOhUYVZ12xUnop65qGteuhktxAzkUPHkXpiJ70hCzlucI6gxXe4ZdE85++ZJGMyK
 RmAqKK1SsZU5zqrdxMoOObTmA5kcCu9JaibyrBmJhjw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=0iwm3f
 U4OO9eu4AJAYiIR1SH2rq3+N3spRKm1KZEjdU=; b=gq9+2IYFS1vATyN6y7WLs0
 sZb76dQa8wn/y2sBK6k8RQMl2frufzSRm/HTnez4CU6JTzMLj/0ZyCpBQGtzwiEV
 vOkxErnyHTtmpbZOTntJRRhRUc49AlBjlhEgyiymyfMM6GoHokxQoAwBfnXcagGI
 gsj+y2s+gfR2KkJxXHNosnqRarNRw8UKPsj/f6uFKKHJunx7R01NFMZ3WfYTCE9f
 HATitnV09pzAVnEZGBi26gDvAmkOeuvz+taskX9xiD3HknuK0TDQMteI+q88a45S
 bq/a/z+IyvfbxiJDKYj2wC3hYOtXIYZAY2oy8sa/W5ILYqd5TFlV55SnjCRhMzVQ
 ==
X-ME-Sender: <xms:DU1CX_wQPpiEgfl-ocy2ZxaS98e5YZiJNSJqEvriAY85Zp9FY8lZ8g>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedrudduiedgfeeiucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepjeejrddukeefrdehkedrudelheenucevlhhushhtvghrufhiiigvpeegnecurf
 grrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:DU1CX3S_9Q2aNDm1yrxnzK5xp016UTYMI_zEqShVtwUdc_XJohmx8g>
 <xmx:DU1CX5UU9ckfWhqqOgMqzZLWNzdcap8M1nJKe6vHznVOW2F11ZyNpg>
 <xmx:DU1CX5gNF6Ihq9wmW1JYsGJoooW-zr4qy_QAcFhWAjv8ohYcmyy8kA>
 <xmx:F01CX9z531qnz59saLT5IXjTZj0zCvOx2tTKkO5Ol7gz58TbjZpXvA>
Received: from vm-mail.pks.im (x4db73ac3.dyn.telefonica.de [77.183.58.195])
 by mail.messagingengine.com (Postfix) with ESMTPA id EBDF5328005D;
 Sun, 23 Aug 2020 07:03:40 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 2ea2927e
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 23 Aug 2020 11:03:39 +0000 (UTC)
Date: Sun, 23 Aug 2020 13:03:41 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 5/9] luks2: Improve error reporting when decrypting/verifying
 key
Message-ID: <4b820da6c5992f188fd248036e81d1a005ac1e28.1598179677.git.ps@pks.im>
References: <cover.1598179677.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ikeVEW9yuYc//A+q"
Content-Disposition: inline
In-Reply-To: <cover.1598179677.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.224; envelope-from=ps@pks.im;
 helo=new2-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/23 06:59:58
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Sun, 23 Aug 2020 11:05:14 -0000


--ikeVEW9yuYc//A+q
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

While we already set up error messages in both `luks2_verify_key()` and
`luks2_decrypt_key()`, we do not ever print them. This makes it really
hard to discover why a given key actually failed to decrypt a disk.

Improve this by including the error message in the user-visible output.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index fa4b62825..7c530dd1a 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -611,14 +611,16 @@ luks2_recover_key (grub_disk_t disk,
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
2.28.0


--ikeVEW9yuYc//A+q
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl9CTQwACgkQVbJhu7ck
PpQckA//ZRGZi5rNTGfFL0m5K1rBn4dNCaeo6IQ6cxDjTu0vDNSSym5t7YilvJy6
7EgGM5ehnJcq75hZWPWWUSFU8+eX1hISd2AVBadpnR5nRzhUTG7xRSfG+BMCdBwm
kA9R+ixVn+gt5CBmnK/FT37vNjSe2fOyIDgBl7VFj9+1t6e8i3qQSBKbvErWaFk8
iukpANTphyAFNcJUOUzKsC86ZB6x5W6SvvRLFvnswyhq9sAOViXptKckhhwel9zg
9Q0pQQLfIjDhC/uU+/2FNeLhrx2B3cEOS5q3QEbCpYJR641zGDE/mCzc8vEytKqX
kOPVwcnNVDqRZ8qJh6AaYvscWT/I/RbTjXzK6kOdHabGMPNY4UWK0Y4Kk7lI2B69
ZZtvlsSnMh778QA2mAYTbRqG0ixerI8x2Ec8TgJTxcBxao6sgZewNnJW2Jf1+YgF
MTluc1ft0qizV7h6qM8C1F5nr+apabwDuz/ZFQKQjC5JY7CSS6MunU+nRz4RP8xY
oDy7rg15ubxZBohB9S5WWK0msutIB80gu+52OHDEcCr2mRonlwFPJaFzt/8/d/h6
553rpqLqfgH2vnZYg0bUzreccCU0knvawYJttyDR4VQZaxYDWNO4eKGEF8a9rrQ9
KIU5i2na1UIkap7/kJF7oUvat2TJsurvdTtO3fNHHTVcA5zCVzs=
=qkcQ
-----END PGP SIGNATURE-----

--ikeVEW9yuYc//A+q--

