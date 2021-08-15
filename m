Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mFE1K-0000As-L2
	for mharc-grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39196)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mFE1I-0008Uo-4O
 for grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:36 -0400
Received: from out2-smtp.messagingengine.com ([66.111.4.26]:44863)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mFE1G-0005Vp-JW
 for grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:35 -0400
Received: from compute4.internal (compute4.nyi.internal [10.202.2.44])
 by mailout.nyi.internal (Postfix) with ESMTP id 278B75C0046;
 Sun, 15 Aug 2021 07:09:34 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute4.internal (MEProxy); Sun, 15 Aug 2021 07:09:34 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=CWCoWs4r+TFRwnh/2CH/n1s57tD
 QjWqh1Cm8yUBqpNc=; b=kvxmHRknLRNKhOeFsH6qVKLrjO9i61VtrMst8inWlOm
 2iisHfplrFHwe7gHcsA7tz0lOj+7hJmknKwKgA8kG7eyLeUMxBJjVbz57S6YuvZE
 8gMbI1q8gDQaCKgtxtkHfldYXG0AQ0imuXS49RgpQ8Kniv0n53jI2tq8tvSv6/st
 aQ02JwLGI1oNhp6rAf9mLdCL4gIW+YNuPH0EokrvPADUj04R1j7ZJ7Ew+uTr414d
 0gp2QeF6UTQdc3Ohy7EE2ipW9fi3bON0ifeWRlidXQvrQyWwQxYunO8l+Ux4EMpA
 UXxeNEpxG2luIdDF277KxEVZXBz5i3zP/Iz6o3hPLtA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=CWCoWs
 4r+TFRwnh/2CH/n1s57tDQjWqh1Cm8yUBqpNc=; b=AwSnnchFhRHGR9uLN4nrY8
 yOkwS4oFY7qi2Ai7m6KvZsnXntqldWv/i7B8z/Ym/nNHdKQVgu2n0heBxmiBE8it
 yPRN0a+pgiQT1gx71xJT//UD6/2BlQRbWdwExAdp9VQciHG2s8tyZFLUu/R67VhH
 a+fLb/4MuR9Mc3gUMV0WSw4yhbF8ux9yffj3Zg2OsPbEcobExtOd6ZKHLuEMSo37
 UlQirIG/++vOtcy11irrAx39U8Fy3KpUpHKf5KBPn9k/9XAKLFhFCY91ADu3iLle
 Yiup677a/sOLMJj8/bKfpoHKgbAr97J877BhVSDLyBAXWD4wnqprwu0ZegWJE8jA
 ==
X-ME-Sender: <xms:7fUYYZGM6ikps0gO5hwOFUHY8h4M7T8-ULAVmXdh8AjY4PqNvmriIw>
 <xme:7fUYYeU7yi5z1eRxz7VWyIVkJ5YL7FAdqnbS1uv4YXYvC7AcSP_-5b448gJ5-3W4P
 ocwcxuidSWQ8y9Lbg>
X-ME-Received: <xmr:7fUYYbKWZ2LlnR--W_OjZEaSQ9RnX7UHrkLvOQ5ChxiWHpqX-urhcX7xN-EzBbGxNHkTnZAC5tYIoHbQzqKfLjwzXgFBwbum8NtlZVUYJnGQ70O8M0kfPqs>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrkeelgdefjecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:7fUYYfGBeoRjtMym6S0DaKT2Bk5YDdri_jahKxJVp9CkBTZJcp_QlQ>
 <xmx:7fUYYfWdV31XRiDyGAGSgYPgRO95U0lzDByJHdJ-tpbE7htAIj4syg>
 <xmx:7fUYYaP7-qoQG_9A8EVkqpbuvHYxF0t_iZPI0GifaBy3nNhEZtk4jQ>
 <xmx:7vUYYciUmk-wFBsg4JjZgdyYVJhC4rLlVhUhhO3D3fmY8HQijZX_9Q>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 15 Aug 2021 07:09:32 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id ff4f51b0
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 15 Aug 2021 11:09:32 +0000 (UTC)
Date: Sun, 15 Aug 2021 13:09:31 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 6/6] efi: mm: Implement runtime addition of pages
Message-ID: <0a3ef3d2ae8a4f875448951fa5e673cff5df08d9.1629025332.git.ps@pks.im>
References: <cover.1629025332.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="BfqTsrwv+fbyd4oW"
Content-Disposition: inline
In-Reply-To: <cover.1629025332.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.26; envelope-from=ps@pks.im;
 helo=out2-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-List-Received-Date: Sun, 15 Aug 2021 11:09:36 -0000


--BfqTsrwv+fbyd4oW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Adjust the interface of `grub_efi_mm_add_regions ()` to take a set of
`GRUB_MM_ADD_REGION_*` flags, which most notably is currently only the
`CONSECUTVE` flag. This allows us to set the function up as callback for
the memory subsystem and have it call out to us in case there's not
enough pages available in the current heap.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/kern/efi/mm.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index ced3ee5e7..f3d2e2b99 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -482,7 +482,8 @@ static grub_err_t
 add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
 		    grub_efi_uintn_t desc_size,
 		    grub_efi_memory_descriptor_t *memory_map_end,
-		    grub_efi_uint64_t required_pages)
+		    grub_efi_uint64_t required_pages,
+		    unsigned int flags)
 {
   grub_efi_memory_descriptor_t *desc;
=20
@@ -496,6 +497,10 @@ add_memory_regions (grub_efi_memory_descriptor_t *memo=
ry_map,
=20
       start =3D desc->physical_start;
       pages =3D desc->num_pages;
+
+      if (pages < required_pages && (flags & GRUB_MM_ADD_REGION_CONSECUTIV=
E))
+	continue;
+
       if (pages > required_pages)
 	{
 	  start +=3D PAGES_TO_BYTES (pages - required_pages);
@@ -559,7 +564,7 @@ print_memory_map (grub_efi_memory_descriptor_t *memory_=
map,
 #endif
=20
 static grub_err_t
-grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
+grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes, unsigned int fl=
ags)
 {
   grub_efi_memory_descriptor_t *memory_map;
   grub_efi_memory_descriptor_t *memory_map_end;
@@ -614,7 +619,8 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_byt=
es)
   /* Allocate memory regions for GRUB's memory management.  */
   err =3D add_memory_regions (filtered_memory_map, desc_size,
 			    filtered_memory_map_end,
-			    BYTES_TO_PAGES (required_bytes));
+			    BYTES_TO_PAGES (required_bytes),
+			    flags);
   if (err !=3D GRUB_ERR_NONE)
     return err;
=20
@@ -641,8 +647,9 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_byt=
es)
 void
 grub_efi_mm_init (void)
 {
-  if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE) !=3D GRUB_ERR_NONE)
+  if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE, GRUB_MM_ADD_REGION_NONE)=
 !=3D GRUB_ERR_NONE)
     grub_fatal ("%s", grub_errmsg);
+  grub_mm_add_region_fn =3D grub_efi_mm_add_regions;
 }
=20
 #if defined (__aarch64__) || defined (__arm__) || defined (__riscv)
--=20
2.32.0


--BfqTsrwv+fbyd4oW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEY9eoACgkQVbJhu7ck
PpSFbQ//Y5G9FkVKWEwCrB7KhbF9pcmTobET1Q7lvrVtK+XArMuZQn/aDTxjoXM/
87qMkF2OTko79/z1nzveDODPtR1E48jqR41+Qz7CICOH+8oG2Ur+MZt5J2T2M/Gf
JsqJ26Fk36A86IoZHZ73yfHCWgtQo4+jckOLJkGbTmlriOWSOCfvCKIt7aF0Z2Wf
SkfEt0UMV6i81HKkZ6v+nPJJQmZQp+pTpOWr7hrjx/6nUT1QadVQoVL8YYKKxHcX
zMkT7hAg+D6vAVJhfOSt/VoMcBJeBK8Or2OD5gDOKcqZ19nixa1u3r6NnkkG10OH
PyVL35svdUMMiIC2LXy2YCf7hbrOCOuCk10sT8Q05TrDvFpkvOn6QcGhvcSXtzmB
5wju6EVqCtIrrcSYl3Y2bWjrKFZXL3w1vOUnObF3yae2soR2h3Nvgyg98J3Qoee+
7dNYGs3WmDb3wF9p/0TY54g89ZotKwZUEuaVu7qtcp3y6HpmcZ1XbnA8Y3aWmdmm
EeiUKAMSacyqxt1QBWciQTs7BaXWwxj8hI8xDjpCEMVFCux4nxdw6aXQXqocAaor
mDhjjriqmwTRNpZnUlUkScwczSJuh5WqnLWj5RKC01drUlcbnJjvdsaU1VAvzEju
24KGNqanC+jc1ZqKcx4eeCQHF21x8+xgsmgjYJZ8PGptT0bg/Xc=
=PvkK
-----END PGP SIGNATURE-----

--BfqTsrwv+fbyd4oW--

