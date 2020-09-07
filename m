Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kFJ3q-0003rd-Di
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2020 11:28:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60130)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kFJ3o-0003o8-VI
 for grub-devel@gnu.org; Mon, 07 Sep 2020 11:28:00 -0400
Received: from wout2-smtp.messagingengine.com ([64.147.123.25]:60183)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kFJ3n-0007ES-D5
 for grub-devel@gnu.org; Mon, 07 Sep 2020 11:28:00 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 15C0BB47;
 Mon,  7 Sep 2020 11:27:58 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Mon, 07 Sep 2020 11:27:58 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm2; bh=6raDZJbSPXCTE9suYvAK2zTwz2C
 RFAXQtof9R5n8epU=; b=YdxvYpKM6E3Mfm1y2SsT/z1VQSVZn0kjD5uLvli4LRW
 yPLLr6oQsm/6+OYXOnsdpZwcNKCL+5BCFkJNqo4A7yvJ9OQYXDSGW+2Xkep2gcJ4
 z/CDJcEqwWkSGE1Ocb8nncDq65Ep01u5nfDTFerXH5hnfwKlUmdnUN1R1w7aqMWQ
 Z6uq78b2EoD+TH0i1qUaruSY1E8vVsTfpxN+SbpLIhZ65auZgmOGlFS0wzNPAyWn
 Jq/zRX9FuQ4GvmFIR3Q3cGKqG/mHAhVA7moFR69l8eeuRJoBwT/lRa+R3s252l7Q
 hOA8ziJ3EcB+Y6GGxkfA0FIVUuRnKqtHfHsFuJlR1Yw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=6raDZJ
 bSPXCTE9suYvAK2zTwz2CRFAXQtof9R5n8epU=; b=faOcRq1WPMERdVdqcIGq64
 Ba9LjEJg8mT2y+AlqIhBzXU8zOiTkh5yn060Ex3WYqI0D0tbtVURWhQZq++iovDc
 MkdlzEwd9eJt2pwGPQzGDddPcfb4KtAV+BWhRxaIqxKH8ph1oDQuDeEzjcOs0Bz4
 IMZ7s1SXNSx8Hd+ih48m5mu/H2sBZVpXWybTKlxLI8T1QnJhskasWvTh6QgCAnOv
 uuuFWsQzn9Eot/BJgnlSiacFm080xwX5vF4J/Rpf5ReYWdXCMFT4+XrRgRgqTiDw
 6hBji7dZiTvzTLsw97PoV5ZSqE2z18VMD/YZI8XpBT/o1LHJNtCl/UuiF6lAEY7Q
 ==
X-ME-Sender: <xms:fVFWX-0Z4xwByuW8MKo7ws6fWGdB78jqU9rpvenYYpybm3MEyhO9wA>
 <xme:fVFWXxEUbwrX2g9shkHCvhQUBqeY-BbiDSQmT8UQKBQOy1kMsvq_OqZw_4ltiKeqV
 v8yty6PmRe1La3daQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedrudehtddgledtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepkeelrddugedrfeekrddufeegnecuvehluhhsthgvrhfuihiivgepieenucfrrg
 hrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:fVFWX24pX3KlD8fdS7GhEHM-OIp9uwOT4G6flSNOO6JwkfVuyOUQlA>
 <xmx:fVFWX_3jCAwei1fZFYp836kfXYnn4tS9idPXz5ZRnJjynInoGZ2a8A>
 <xmx:fVFWXxElHux5zRFuvS7386cJtM9GnEATKggaundTaARBQ6mY0lNdWQ>
 <xmx:fVFWX_ORp0R6t4ESUiM7CBIcTY6InGYdIWbJh0AvHSl9HeMnFPE0TQ>
Received: from vm-mail.pks.im (x590e2686.dyn.telefonica.de [89.14.38.134])
 by mail.messagingengine.com (Postfix) with ESMTPA id E2CDC328005D;
 Mon,  7 Sep 2020 11:27:56 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 2d1e2863
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 7 Sep 2020 15:27:56 +0000 (UTC)
Date: Mon, 7 Sep 2020 17:27:55 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Denis GNUtoo Carikli <GNUtoo@cyberdimension.org>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 6/9] cryptodisk: Unregister cryptomount command when
 removing module
Message-ID: <7ef38470b44756db74928b0ade215b566503ef0f.1599492346.git.ps@pks.im>
References: <cover.1598179677.git.ps@pks.im> <cover.1599492346.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="6c2NcOVqGQ03X4Wi"
Content-Disposition: inline
In-Reply-To: <cover.1599492346.git.ps@pks.im>
Received-SPF: pass client-ip=64.147.123.25; envelope-from=ps@pks.im;
 helo=wout2-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/07 11:26:12
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 07 Sep 2020 15:28:01 -0000


--6c2NcOVqGQ03X4Wi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Glenn Washburn <development@efficientek.com>

Signed-off-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/cryptodisk.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 1897acc4b..b2c6e9a7d 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1311,5 +1311,6 @@ GRUB_MOD_FINI (cryptodisk)
 {
   grub_disk_dev_unregister (&grub_cryptodisk_dev);
   cryptodisk_cleanup ();
+  grub_unregister_extcmd (cmd);
   grub_procfs_unregister (&luks_script);
 }
--=20
2.28.0


--6c2NcOVqGQ03X4Wi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl9WUXoACgkQVbJhu7ck
PpRKsg/9HNYsEL8vdiy5RlMW/2cQqD/W5/IlhFBUKuWH86e7ClgrElaq3DoBznCa
3A1jt/8YJx62a+KfGNb6VRkJLtP/jSsMrvjLtIFhd5LK8b83/gWQlCZU3Z+wzNZ5
bHzUiYZDTIHY72uh/gw8b853JlwukjsWZebxzwKNkWS33+ntXwblCix7dIU/usyk
Ru63BDGeui7YhucM4GC0drqWB6HjumAk9/Xc/R6jKbC6Rf0AHXtKKeDUj/ppQ2r5
uZVDXdupqN+XYV6COmfNiVmH4xdSk0GbUQmDY+yfJgOgbbiobGREsoD9SNgEIRzk
RIuyUuyH9NvXDsSctYHK7FBYF2xDnBClyBfneGIZzL8XaEaHumYARPHwkgYdfWbt
/VScY6JUVA6g5waAoyGZiEShufb0QFgZ01k3w789aaqkporJHUz//4ivEHLDyenu
dhV1XKileBb1zeEe+HdP/en1HG8hYaY0CNbEx3azXGrzJ56Y4J9V/2zmx1ECnNW2
G/ksBm2bGUtLFFUoAbN8vOi38NKBBNK6luuF5Zir3ttNC9wvZXLFe6SUMf1NXj6e
KpIydTQze9aLVno6gIOLew2pdSFMjUGQV6yJbMLFLntPR3D5T1dg8aVQ/3DAZmUX
Lk/9SWMUAB3vCGMBXAy230cUJLvqR5+7mJedzAPZZri3OtRD2Ls=
=lzTk
-----END PGP SIGNATURE-----

--6c2NcOVqGQ03X4Wi--

