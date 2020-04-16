Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP85v-00027R-W1
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35895)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jP85s-00024y-MT
 for grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jP85r-0001H4-N6
 for grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:28 -0400
Received: from out3-smtp.messagingengine.com ([66.111.4.27]:55253)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jP85r-0001Gq-Hc
 for grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:27 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 5F3305C02F6;
 Thu, 16 Apr 2020 13:14:27 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Thu, 16 Apr 2020 13:14:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=iCL6WFROREjSRLxim3P/3jh7AyG
 SIZWIUK9yDx483dw=; b=c3xr08YjjNuB03GPcnz/pHoG3Ku3h6CNO6EVCeXubTa
 fdsdbZnsNJst6xTHhb7FitcR1YlBqpCvj0fpxeFrYaS2jrp7g6zkBMhXk4TBE1Gu
 RaSa4NVieD89L1CP5jtNbkZ1jjirZeIHfjzjBlI6Z8vaqxzJuGkelRY5CKUJE1wz
 7JizmJ6MzwahRkqOs9/SmDCsVD5A9234eYfrMTAJuK6WidaiVSa2wB2DlSQfF1gF
 6GI8GVRY9NEkH6i9UaiKHJ/8/s7S2pTbMyM7X9ZcQb+cwkNKdoVuCf/kBYmhieTf
 suUuyr/0j0bJlVq5LbXQaqXjp9f/q4yHpNzM0Czp0LA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=iCL6WF
 ROREjSRLxim3P/3jh7AyGSIZWIUK9yDx483dw=; b=QV2Q0/FLBBTeM2Spa5FT5e
 x/tKtmWFHUrf8qgQxwVHUNKV4YCnywPB5HWanBhvo9EfVm2twmyZ6SWoO4eMNsQX
 gV+vqTHEKnAT6VrL2kLWYSaKKKIe7c3seGcz/zt8ZzUn54//p4iNFrA+BjYZ3rud
 0YAQDgQdDI8K1JzQSeEYJMWRYPRSt62auEMe1nNQUDxrrT9YCgtecM/akJvMXhZ1
 qHJeglqInHNbADwMxNf4ickiOKmZ5ZNfVYJEaWJsBxDCW7FY0sK8CtWbtKDzGHdz
 erBrGO8Q+PGYnk92GNE70yP1ReKpVrUMxwHoQ8OmCTVOYTA0VURDEt6DEzv/ONTw
 ==
X-ME-Sender: <xms:c5KYXmZakdUuFlYUlI1ZVpuSyUCbfy0W4JzmlhDuDUZE5-HDXvFmSw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrfeehgdduuddtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeekrdehhe
 drudekfedrjeeinecuvehluhhsthgvrhfuihiivgepudenucfrrghrrghmpehmrghilhhf
 rhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:c5KYXvWqdWJnQLO33Pt6vYVqbZtbkS0AblckEWv8HN_iau9ryppgkw>
 <xmx:c5KYXqrz0rqN9GVt1xZOYCvpneDcBiDH2lVj3OC5R6nXnpPSYiH9GA>
 <xmx:c5KYXpefkBKBmQRAt20cCGpcH5W60xbWZlNSPT7LQq26Bu88cxQhug>
 <xmx:c5KYXq6ptvn8yw7x-UXDc3pEygd-cfrEcjibOZHOPq52LndNyfmNAw>
Received: from vm-mail.pks.im (x4e37b74c.dyn.telefonica.de [78.55.183.76])
 by mail.messagingengine.com (Postfix) with ESMTPA id EF676306005F;
 Thu, 16 Apr 2020 13:14:26 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id b8d396bc
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 16 Apr 2020 17:14:25 +0000 (UTC)
Date: Thu, 16 Apr 2020 19:15:12 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH v2 1/2] luks2: Propagate error when reading area key fails
Message-ID: <8edbf018bba349685fc87c48f3241fbcb36b83e2.1587057064.git.ps@pks.im>
References: <af9432230fb85ee7c3b12b6115f860eaa1b16485.1587032245.git.ps@pks.im>
 <cover.1587057064.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="k+w/mQv8wyuph6w0"
Content-Disposition: inline
In-Reply-To: <cover.1587057064.git.ps@pks.im>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.27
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
X-List-Received-Date: Thu, 16 Apr 2020 17:14:30 -0000


--k+w/mQv8wyuph6w0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

When decrypting a given keyslot, all error cases except for one set up
an error and return the error code. The only exception is when we try to
read the area key: instead of setting up an error message, we directly
print it via `grub_dprintf()`.

Convert the outlier to use `grub_error()` to allow more uniform handling
of errors.

Signed-off-by: Patrick Steinhardt <ps@kps.im>
---
 grub-core/disk/luks2.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 65c4f0aac..e3ff7c83d 100644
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
--=20
2.26.1


--k+w/mQv8wyuph6w0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl6Ykp8ACgkQVbJhu7ck
PpSrng/+M54N2kj/Vg8enU6534RN8cq0kD1lJRNts9jyR6uB3RnIAd9X42iRc4S4
qEMoGrHVC/V50k9JmJuG9BIFasVfxr1nWPeZeoGW0vfDu/NzP2Ie2JXm0ErhLVr5
LF8cW9mgIHvbOWI920AJEouQVfWS5NEEDM4HTR8TIUG3rpghprOnICAtq6MqHWO3
i0XoO0w0awKj5JpznIUs0h29CPJhAxAzEzi2SUJlzgnIktWUMlCcdYRCDvTyT4iN
gGsrbEQ/EVe7N/O91cDG+7FLRfQVch/0z3ejRtXciB1Y7vrx/7suXjNTgtMe3TZg
xknMCFt4RuuWPdQfDTM1zLwf1qvS4FZl9ZSCqe7RIWjQSBL0+kricxftXVrFDvAp
PM2C1tan0U3cs0Q04vD0gcNPWOqgHbugNtiFNjfHPcBKJ+pCTnWf3lQ6utp/zqY7
s2mw/GbtVHYlQua4DPW2Bj9rvoLhqwwbyIgI+iDKbNdy+INATvLFEm2mBXDU5UIg
AukZo4SDKhrkiuSzt89+WZUEHKuWdys7+lHLVTj7kHdUr8VviRm4pCTbYnkZH+eY
7GfI0EmSY0hnWacw/rlHI621wyEFmMGr5B/HVGTUmrUkn2S2IrJQiX3Xd3CNXtqv
Uv/wiktJ6H5l3N6mR3BWfUgfm8zUgULLJIJWq3JGwpEcNFLQ5mo=
=Gtgj
-----END PGP SIGNATURE-----

--k+w/mQv8wyuph6w0--

