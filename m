Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jfqCD-0006kK-Nx
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2020 15:34:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48230)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jfqCC-0006gj-34
 for grub-devel@gnu.org; Mon, 01 Jun 2020 15:34:04 -0400
Received: from wout5-smtp.messagingengine.com ([64.147.123.21]:39135)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jfqCB-00026O-3X
 for grub-devel@gnu.org; Mon, 01 Jun 2020 15:34:03 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id CEDC5A49;
 Mon,  1 Jun 2020 15:34:01 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Mon, 01 Jun 2020 15:34:02 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=0Nb42o/5ImlDQSwxV0HP6Oae4iY
 IQiMWq5tWKMCa0MI=; b=bF0wa8uLWFhQAeoEgW9K+xs+ysr+00SsiD2nUoJqpWt
 9dOFGMyZy0UYuuLscPLsat4LV4mbkhHXB1SWvcWg+Dch0gEVAEd0W8MdU/r/cKQI
 Wc5cL7VxKuomGK2SCtUAYwqne5+8WsP/2ZZwqMgarQRF+PF2AKsyu70nYapmLOtx
 /52BCkSY3yjElVZuP9IRG7hh3hx5FANkUO88tFjRzcqt3T4M4jrmeVM2u9daZDB+
 g0+rB2Ky7vwiKoXNyEadZx1w5XJViUeO+HUCfbMksgsD1o1RdVc7vWuc80hg5Sn1
 mqOlq7kc3Fd5ydhPrY4ryNiofO6fyAKnRYQEm3+SKoA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=0Nb42o
 /5ImlDQSwxV0HP6Oae4iYIQiMWq5tWKMCa0MI=; b=bHa/bhA1j4IBqQBJDmYFYM
 U0sotWBmnJdJr/5XxpaKlCqVHLqnQCQ9pzq5Xr5uSycmEibZ2l20zJ+i8AwvgY4Z
 MSOY0GIZZGnnX/3NdpPkL7KB9SgHWBxMCkXQVdtoZeXYgfIuKjpCqUWMGdt6bf61
 jHbTbmbb8iXw1hPSm8ovb+lpDXCU5Un3QQ4XN/RLN2RlOIjqaHNfIFmzVjUOJZMA
 JbgvW6tDmnr0kVDFo+RXA5W0SvpqxrKlzrJnc1UJ3mD0SlFfT4tzXluM3/f+7bJ6
 WErG73KGGpavBaQMNUiZAkrroEbJcAp0wPJrJ/CxuVbHFmPnUC9Tj28NgloAtRwg
 ==
X-ME-Sender: <xms:KVjVXitpsWwxGaQBIJGHowAplz6wyTOG_vJWiZuOChO6WZ8r680T8w>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrudefhedgudeftdcutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfh
 necukfhppeejjedrudefrddvfedurddvtdefnecuvehluhhsthgvrhfuihiivgepvdenuc
 frrghrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:KVjVXneFoDHH0JFu4wemLPkZjeSjcyOKtJbwgwBVfw1Y6JpmmjzHAg>
 <xmx:KVjVXtwVVowlNiWS-U24HJTp3rxUiod1fCLeScoYEbDpRWTLww83zg>
 <xmx:KVjVXtNi_kt6SdwUN7FqiWj4H5JFLrl8CvZfLcfPzP26wi6-AFTfeQ>
 <xmx:KVjVXjJQjbuVD8jBX1wKKL8lcwjsszaCW24qr4E4VHbm0t-cNLWp8g>
Received: from vm-mail.pks.im (x4d0de7cb.dyn.telefonica.de [77.13.231.203])
 by mail.messagingengine.com (Postfix) with ESMTPA id BB0A530624CC;
 Mon,  1 Jun 2020 15:34:00 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id eb2f3794
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 1 Jun 2020 19:33:59 +0000 (UTC)
Date: Mon, 1 Jun 2020 21:34:48 +0200
From: Patrick Steinhardt <ps@pks.im>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>
Subject: [RFC PATCH 3/3] efi: mm: implement runtime addition of pages
Message-ID: <008b751dbc5555bc14ef05d9f05857a4ae1cf111.1591040037.git.ps@pks.im>
References: <cover.1591040037.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="GvXjxJ+pjyke8COw"
Content-Disposition: inline
In-Reply-To: <cover.1591040037.git.ps@pks.im>
Received-SPF: pass client-ip=64.147.123.21; envelope-from=ps@pks.im;
 helo=wout5-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/01 15:33:50
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Mon, 01 Jun 2020 19:34:04 -0000


--GvXjxJ+pjyke8COw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Adjust the interface of `grub_efi_mm_add_regions ()` to take a set of
`GRUB_MM_REGION_*` flags, which most notably is currently only the
`CONSECUTVE` flag. This allows us to set the function up as callback for
the memory subsystem and have it call out to us in case there's not
enough pages available in the current heap.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/kern/efi/mm.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 76f0f6a0f..092097355 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -468,7 +468,8 @@ static void
 add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
 		    grub_efi_uintn_t desc_size,
 		    grub_efi_memory_descriptor_t *memory_map_end,
-		    grub_efi_uint64_t required_pages)
+		    grub_efi_uint64_t required_pages,
+		    char consecutive)
 {
   grub_efi_memory_descriptor_t *desc;
=20
@@ -482,6 +483,10 @@ add_memory_regions (grub_efi_memory_descriptor_t *memo=
ry_map,
=20
       start =3D desc->physical_start;
       pages =3D desc->num_pages;
+
+      if (pages < required_pages && consecutive)
+	continue;
+
       if (pages > required_pages)
 	{
 	  start +=3D PAGES_TO_BYTES (pages - required_pages);
@@ -543,7 +548,7 @@ print_memory_map (grub_efi_memory_descriptor_t *memory_=
map,
 #endif
=20
 static grub_err_t
-grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
+grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes, unsigned flags)
 {
   grub_efi_memory_descriptor_t *memory_map;
   grub_efi_memory_descriptor_t *memory_map_end;
@@ -597,7 +602,8 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_byt=
es)
   /* Allocate memory regions for GRUB's memory management.  */
   add_memory_regions (filtered_memory_map, desc_size,
 		      filtered_memory_map_end,
-		      BYTES_TO_PAGES (required_bytes));
+		      BYTES_TO_PAGES (required_bytes),
+		      flags & GRUB_MM_REGION_CONSECUTIVE);
=20
 #if 0
   /* For debug.  */
@@ -622,8 +628,9 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_byt=
es)
 void
 grub_efi_mm_init (void)
 {
-  if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE) !=3D GRUB_ERR_NONE)
+  if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE, 0) !=3D GRUB_ERR_NONE)
     grub_fatal (grub_errmsg);
+  grub_mm_region_fn =3D grub_efi_mm_add_regions;
 }
=20
 #if defined (__aarch64__) || defined (__arm__) || defined (__riscv)
--=20
2.26.2


--GvXjxJ+pjyke8COw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl7VWFcACgkQVbJhu7ck
PpQq7A/+KxPjbJ+WZRSY/Z73NPZCIkSwSsCOpiheKhV1R0QruJJ9z5VW9krIlQh7
yAelCu3PTG9Df+lsBlNvyZrKBnpCm9S3KqeYexJk3k553ysIbfnQjXCigCgbFCOH
bYGTlvyyWiEo4fJ3VVsjCRb/G1kKuiul4OnmmOJyyDXXFew6eoiSkPLaHbzrI8rn
d+AWuS3NtWlK9VzY8kGnwMAgWLvWBopC8ndYACqIlQ3KzwnALfNcVJ0JD1jHM+Y5
R/wiFgBMn/qEMibpjlFz6cvasok2VnLDM4/VHw5CXhqXR6hySR/lxMOx2/ZjB3DP
DTsXXLY6LtaZKJFHZRL5AlPibr1T3ZujKgJn3lnkdhbn+s0XiAQOUDZqfrS5xoUA
mvp3BGxg3VuJHtGhvaZB20zMFj3NC1Yjbl52EIj8c33lCefFrJQDz/VX+UWjbZ/Y
lSo+8XzULVOAOXAj8Ptu/MAnLKoAitq70U30eSuaWwrgqNZUCv3YnwMfy/aP1Ivp
DH7ckF0ktN26SAKhqarTpiHSegiqetaijaRj4gHTU/ELXx1fTR55WHJzO9msFdpq
iY/tyGPjacmHrTPbkjnqf/vo4OiA2q6HR/sxESTFoDV1dVzHHr0N1QPp53eMkZ8+
ibhniiZqE+2kL6Mil5BPmo0mXM7O6Z9LwM0QlPhtOMER1N4rTNM=
=8+LM
-----END PGP SIGNATURE-----

--GvXjxJ+pjyke8COw--

