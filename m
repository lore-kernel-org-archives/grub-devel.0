Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kAqXD-0006yM-W3
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2020 04:11:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:32802)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kAqXC-0006vp-TP
 for grub-devel@gnu.org; Wed, 26 Aug 2020 04:11:54 -0400
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:46851)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kAqXB-0005P8-5F
 for grub-devel@gnu.org; Wed, 26 Aug 2020 04:11:54 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id BCF5B109A;
 Wed, 26 Aug 2020 04:11:51 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Wed, 26 Aug 2020 04:11:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=IgU5+uPnDHmmHc7B58T20uG0dac
 Z9sexgHb+9oK7a2c=; b=KKjgj+FrRN/OH8rfbwGQ0aBXCROTFhTIb8+zdFfE+CB
 hQw16usRv9zHrH4pLmKupa3gQ+YKii940bPFOvOMM/w9ubAfjRtFcBuMtR6vzr0x
 tmkLah/k7ejSXr+b8YM/Mm8ye4qsnbJhivpzKLMWzrtlvWMkFmKO/zt2NNlqZlIf
 A98/ACaZGh8Vm9NUup71/bD0jCMvUXJhDmYzIMVLhrRUWEaeOcOOBZoh0HLDxjbT
 Pl0aN8HeJLIL1dCngh4AiADUlhXdHe1PHhMG7Nj+REB3pZivBOjvZ2kakj2vVizc
 eiMUjh0JX3yl0AI97LQF6YOi50MbRe3kEVt2BLj1BUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=IgU5+u
 PnDHmmHc7B58T20uG0dacZ9sexgHb+9oK7a2c=; b=ssxxnMMJDfxpdpnAz6Phci
 IW8/zFS4nVsxy4zC90VM4psetGMVZ2/9yEqG3eX5CYmP7Ycwa4terZPBut7MDiKr
 rww09BySDaaORtcnPskAuT/yhT6lvKaDlQjyndVDO82Kth17T8/04kXGzIMEqqGa
 pd33P9FcS9kYx+JoVUoZRX2tvGYcMtBa07gPRfgII+hiYOgiWpype99U6MXMCvoi
 kt/kQnlpw+cHHxg8EU0R5Bubv+Wy8okT3trXB7iwTsIvahZs8UzVXl+UOq9WLY8I
 /0UML1kMid/mn9jwA/vDQ1QEIcTvE/4uFa2FQBenAbPH97b1PTNoHbcNYCYAe+VQ
 ==
X-ME-Sender: <xms:RxlGX5KhFxzfuFhq-u6GKklzJV1B83ZSoHLoZQ6N21D7g4ESEQbWUA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedruddvvddgtdduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepkeelrdduvddrfeekrddvfeeinecuvehluhhsthgvrhfuihiivgepieenucfrrg
 hrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:RxlGX1ITxwdFhKCpaitazaWI3bP-9afFbFrH8AsteSd2Jmwg7LbW4Q>
 <xmx:RxlGXxs-Fw7zQi2oH4zyiUQo_qioGC0uA4jcPRhn5s2pE0RQfnezjg>
 <xmx:RxlGX6YfedHDw5VnIzgWYul4H9IIOyxfRB4NJD73qUqrkWpbOwh2OA>
 <xmx:RxlGX5DjxSf7JOp3IhAtKxn4mZekKKmPWtdmu5BX74xDEL2RdFLkVw>
Received: from vm-mail.pks.im (x590c26ec.dyn.telefonica.de [89.12.38.236])
 by mail.messagingengine.com (Postfix) with ESMTPA id 935A3328005E;
 Wed, 26 Aug 2020 04:11:50 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 59e78cb4
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 26 Aug 2020 08:11:50 +0000 (UTC)
Date: Wed, 26 Aug 2020 10:13:48 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Denis GNUtoo Carikli <GNUtoo@cyberdimension.org>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v2 6/9] cryptodisk: Unregister cryptomount command when
 removing module
Message-ID: <dbf25a0aeb1207528702f689a9adb61b768810bb.1598429170.git.ps@pks.im>
References: <cover.1598179677.git.ps@pks.im> <cover.1598429170.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="HlL+5n6rz5pIUxbD"
Content-Disposition: inline
In-Reply-To: <cover.1598429170.git.ps@pks.im>
Received-SPF: pass client-ip=64.147.123.24; envelope-from=ps@pks.im;
 helo=wout1-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/26 03:16:08
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Wed, 26 Aug 2020 08:11:55 -0000


--HlL+5n6rz5pIUxbD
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


--HlL+5n6rz5pIUxbD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl9GGbsACgkQVbJhu7ck
PpSPTQ/+MTghmrRwUIjzJT6m1slNz0EWRlF3/G/ojekyAcs6gqYoEvhXkVqA7t7s
d2FmgbXwgqH2X8aZEdAkkfpRsRB3Ulh3penBcg21OHcQ55Z3RSCwfRjVOMyfQGEu
KEjKLSrYOySWew/XdIk7tavxEG9maSGVj78tt7YFDavMQKQow7d/A6LhrjCk44O8
ji63fEdBihvVs3XEOLlaSih6MzZo7dyaCSoO76uvK7z/zC05CIOGxCdn9CjvcyE7
nrKmgIkqbYWI4FhfL4VgXL0JSvOUmTIlzFBESLrhIqHScKEgvPoBvZvzjWiI/AbJ
5Vj3obL9T56VzRjnAlDP2Xuvw7TYaKFqYMPDxXKJb9Sr/CxFfQ9tceY5VIna1XwQ
5O2O42sISLkCGl6b2dZq/EWRkxPQd+BuBxoltsIhTbhhk3RhmtEDxzGLVHn/PXTM
7ODIoBsSFwAtO9QhfMo5uAxhFhIfsfXr4rbGD4jb/ihheiAlkfC0lIgW0OplOkTi
8zIHUKyYz7dkQA/NwiYp1pah4WvW6zmUX1xFhBvn9353EGyc+7CgJwmQOcPPLoBy
lSoplrmjM3QW9x0Usq+X9awE7DahMMfclS2IUpFdqSUwD54qlRCQzsSS63Vwzprd
E8oMMSMO+XqYC2vl2oJNu7Qa3s/v1PxDfuckBu8AZ5MTIq5aUxY=
=Ft/C
-----END PGP SIGNATURE-----

--HlL+5n6rz5pIUxbD--

