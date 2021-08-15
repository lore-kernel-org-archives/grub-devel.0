Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mFE1F-0008Kz-IS
	for mharc-grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39156)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mFE1D-0008Eo-Uo
 for grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:31 -0400
Received: from out2-smtp.messagingengine.com ([66.111.4.26]:44665)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mFE1C-0005Si-8z
 for grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:31 -0400
Received: from compute5.internal (compute5.nyi.internal [10.202.2.45])
 by mailout.nyi.internal (Postfix) with ESMTP id D41685C0046;
 Sun, 15 Aug 2021 07:09:29 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute5.internal (MEProxy); Sun, 15 Aug 2021 07:09:29 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=PGZo3JddWXY2L1C5h4Yxs53nOll
 zpf2TvL4yw1ALYWY=; b=YMYvpIXr1QhVzgYhuClJ/kPbY9syOKZbmV4d41djnJw
 FXI2q4Sp4h4HAv61sZvzBaX+52zygRy83Gnido3dH1w+I9Vp1/4HBuaKqPEi6yuP
 Mt4cPpj2lasyT1jXjgXeDe4dWNOGo0GdT85NPWkKSdsNj/EdVSH4P79b4VJPYHOX
 /HlMnGmE8KDnZKVe0Lu7Mwtc7QFYnmBlZsw0sGVTwLc39RQR6sGSFvv255lBZhSD
 dGTEQ2dlxEdCkjLYoJwW7jGzkqe3RAZ55IeKfgn/RyMNGddXKE2ObpEL499R4vws
 yev086mXzvCQjbl9HZmFkgcEegzBxbsmiHRCNqlDqmg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=PGZo3J
 ddWXY2L1C5h4Yxs53nOllzpf2TvL4yw1ALYWY=; b=p1fvMcgGux5mauffVpUyzs
 JnfaasUOiGgTScwt1JKaiNBG+F4Tl267GKafsY2bhkMDDmyiUO0grDgw4gT5TC4f
 2UvNRoTbebYjcSTpeg8U0zfw8Bxg05Oy+62XGgnkJ4uYCYLGb9Fnk0NyL+U8abww
 oI5yGF+LSEiy286Z/DryRIndeCtDQdrOOyrW7lBX1FRgpkiiikkKX94ZbYT56Jq9
 ftsOpBjOfy55WPXoVCFqC+Yj6ecPIhadwQG63Z11RWHaX83n/uD9q6GQJD76DUa+
 N0jNvxY8Az9bThvqnGEN7TOxVPW7R5rx7NdxFbSMo8m2gUWleLzHMvknt3DPLftg
 ==
X-ME-Sender: <xms:6fUYYS87F767qyy_KwRU2cQOylWZ_d06Zg1xwTS6Emlt5rU2LTRGFA>
 <xme:6fUYYSuJWmgWA9MeolrDtqspQBTx_6-wXFzuzBH0fagY97Kgzk6Ajlnql9wASYF5V
 5rti1gM1f1XWzJGKA>
X-ME-Received: <xmr:6fUYYYBhzXoRyP2RYvSVmyn5WAs3PCcTGsjVfZGW-404ZGtPU1PGwc2AjS_juZmOtWve2ZtBoMwokkyQ78h08CT4tjkGkNXKskjbANynOG86ZfiplCxvYSs>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrkeelgdefiecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgepudenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:6fUYYafv7vXFxWmRkhhEUn_sPDHAijGIuwVpS4dTNEfUmynvMd--IA>
 <xmx:6fUYYXPYQ16sGZEtyakcGk5qRetv3EClghvotlHnbrpn-G9Bw90k7g>
 <xmx:6fUYYUkXRdw7DtrTRhwmBxCJugKrz58VNxeULgIMCeY-wpNdC0L-qg>
 <xmx:6fUYYQZhmLzVKYTV6OyDHk8IJw1kOilqvDodcAUn3cs32y2lPi-rMw>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 15 Aug 2021 07:09:28 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 8b4c9ea9
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 15 Aug 2021 11:09:28 +0000 (UTC)
Date: Sun, 15 Aug 2021 13:09:26 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 5/6] efi: mm: Pass up errors from `add_memory_regions ()`
Message-ID: <e90bbcf04f552bffa6593af0467807e3c0500f8c.1629025332.git.ps@pks.im>
References: <cover.1629025332.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="WnZfPlEUNtpaf9pG"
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
X-List-Received-Date: Sun, 15 Aug 2021 11:09:32 -0000


--WnZfPlEUNtpaf9pG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

The function `add_memory_regions ()` is currently only called on system
initialization to allocate a fixed amount of pages. As such, it didn't
need to return any errors: in case it failed, we cannot proceed anyway.
This will change with the upcoming support for requesting more memory
=66rom the firmware at runtime, where it doesn't make sense anymore to
fail hard.

Refactor the function to return an error to prepare for this. Note that
this does not change the behaviour when initializing the memory system
because `grub_efi_mm_init ()` knows to call `grub_fatal ()` in case
`grub_efi_mm_add_regions ()` returns an error.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/kern/efi/mm.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index cfc6a67fc..ced3ee5e7 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -478,7 +478,7 @@ filter_memory_map (grub_efi_memory_descriptor_t *memory=
_map,
 }
=20
 /* Add memory regions.  */
-static void
+static grub_err_t
 add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
 		    grub_efi_uintn_t desc_size,
 		    grub_efi_memory_descriptor_t *memory_map_end,
@@ -506,9 +506,9 @@ add_memory_regions (grub_efi_memory_descriptor_t *memor=
y_map,
 					   GRUB_EFI_ALLOCATE_ADDRESS,
 					   GRUB_EFI_LOADER_CODE);
       if (! addr)
-	grub_fatal ("cannot allocate conventional memory %p with %u pages",
-		    (void *) ((grub_addr_t) start),
-		    (unsigned) pages);
+	return grub_error (GRUB_ERR_OUT_OF_MEMORY,
+			    "cannot allocate conventional memory %p with %u pages",
+			    (void *) ((grub_addr_t) start), (unsigned) pages);
=20
       grub_mm_init_region (addr, PAGES_TO_BYTES (pages));
=20
@@ -518,7 +518,9 @@ add_memory_regions (grub_efi_memory_descriptor_t *memor=
y_map,
     }
=20
   if (required_pages > 0)
-    grub_fatal ("too little memory");
+    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "too little memory");
+
+  return GRUB_ERR_NONE;
 }
=20
 void
@@ -565,6 +567,7 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_byt=
es)
   grub_efi_memory_descriptor_t *filtered_memory_map_end;
   grub_efi_uintn_t map_size;
   grub_efi_uintn_t desc_size;
+  grub_err_t err;
   int mm_status;
=20
   /* Prepare a memory region to store two memory maps.  */
@@ -609,8 +612,11 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_by=
tes)
   sort_memory_map (filtered_memory_map, desc_size, filtered_memory_map_end=
);
=20
   /* Allocate memory regions for GRUB's memory management.  */
-  add_memory_regions (filtered_memory_map, desc_size,
-		      filtered_memory_map_end, BYTES_TO_PAGES (required_bytes));
+  err =3D add_memory_regions (filtered_memory_map, desc_size,
+			    filtered_memory_map_end,
+			    BYTES_TO_PAGES (required_bytes));
+  if (err !=3D GRUB_ERR_NONE)
+    return err;
=20
 #if 0
   /* For debug.  */
--=20
2.32.0


--WnZfPlEUNtpaf9pG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEY9eYACgkQVbJhu7ck
PpQ8oA//VdC2Bv1hz/RkaRrhMM2vg/MSOeCer4RUrDhXWh8Kvt8koc1D7ZoE9MO7
p8h1wkIsEEOrxkF5rwf+D0ZTg6joJcAmXPU/A2BY3oXuMSbKgOY/9/vJfDJio2dt
UNeduTlAJ9YuFtEHEfGEGRVq5egajEoHlas91ScsiYKRqdQmHgkfXeEKGGTr3XMo
RE/FI1duWhmqgzS9kjDq0dbvTtXEBKRndcDPVxyXpFbl1GE+swJzAUsVRNW7PZe8
IYopqz3+6wlp7jo80REtV6ndIw2/N1nvScCF/Mfn5VHf/ObDoWw4cnZvgI/5YEnZ
48v1gMPft95CBjijnoD+F29jFBB6zmK8lFUN4FNY+edoGtlNrmEoZB0FkQJLXWNp
TS6y4EEx9pJzPuxf2VAF5+eMBzqU6f8qZDoty3NMDPNTDXMr0SjeiSJGMfDdU1Qg
Ouk9/I7XOLi91QzbyJP4dpfsI78002rzyibOim8jZ8JFv4InKG1krj1JU2BnVj0h
+7OYIfmDkGZs5ZvZ5PdFgpzqqmlH6wXWZYUMaYHlK2c/mOnJ3ty4NV14cWb8YqrF
VQ3U5EUzUL+8sTQAxwGGCDuC+E6ZuqZ7qVx0O1c5OeOxVh7o3rPLQ24D9a+6J0iv
eGvcgaHX+abwi/1fVL2ItovrGiGtfLtxd8y9G0zctgDBrpqVfvU=
=u8uk
-----END PGP SIGNATURE-----

--WnZfPlEUNtpaf9pG--

