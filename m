Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jfqC8-0006Yc-Hk
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2020 15:34:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48220)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jfqC7-0006Wh-FV
 for grub-devel@gnu.org; Mon, 01 Jun 2020 15:33:59 -0400
Received: from wout5-smtp.messagingengine.com ([64.147.123.21]:46471)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jfqC6-00025w-By
 for grub-devel@gnu.org; Mon, 01 Jun 2020 15:33:59 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 0E500A59;
 Mon,  1 Jun 2020 15:33:56 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Mon, 01 Jun 2020 15:33:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=ciAEJpAvpJYd2qvIByS5t4x/XKM
 9Jcao45SisXAvmlQ=; b=verngqZR0DSE6WkJHQFD82urpAUY+dYwa2N6RgdU2tg
 W1lQ0DVcHRBAow/t0q7WvmCHGlU2Bxc7CUbJj7C2XGCBzKVfcTJES6hP2VDGf65j
 AG5GWU8IW0DZZX5dJdRRTIj4mCDdwewDnqwCsVqRwtZHE0IeEb42boPPM2kxRw6t
 IuXHsxgW1yUBeO9sh5n3d+cotjJysKK7gPy0txXkibfA+7gDCuar3ZRFyXKLpa9U
 8tqe7qIBQSgnRTe2iiSOjEKa1oh5htSjEFOnFCLj1QBM+eNWNZiZhg2znovAgTp5
 Wr3SbDbJ+TnNDPO4AkWdBhLjVLUQwXeClxDwWbXsAAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=ciAEJp
 AvpJYd2qvIByS5t4x/XKM9Jcao45SisXAvmlQ=; b=Ti4XB/aYpTFh0EDe3Uhfuu
 Pcmf9CKq+NFy+u/87X5tya5+vEeaySmYgG5/XT0Lg4XBlwFNGApDh0Soknyw7zE6
 eRRp5ksI/Wo79H9/rqSjJA1sqf2reeEUdKNql5gYYZBahKOP4J81HX3+1iji2EZP
 zgCmEGTVV3bMP5BpzHvxJth4MYBcDiW1J5Zfmp+mAXWjMXgAauZYsf2QL43cV0jv
 xeZvaCrB5E/HurmpArbpDb68nRdhyCdqvHt/+etKmscVcyeQhaO+IOsHxk8ju1Pt
 MB5g4m8oCDlexp+134WfEPHyRRusEzldloSCi6lR4+Gy+/InSA15glA6JOiz4d8A
 ==
X-ME-Sender: <xms:JFjVXlWqybJ1G_1KBypCEF3DA1ZbkA2DZYE2op2ABf2hXT2CdhgPpQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrudefhedgudeftdcutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfh
 necukfhppeejjedrudefrddvfedurddvtdefnecuvehluhhsthgvrhfuihiivgepudenuc
 frrghrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:JFjVXlkAOFMSa_1EPH5njdlR4FVv4XHyt4gIX-elTuJIVGc6F2h66g>
 <xmx:JFjVXhZ0lDYXPT105EN25zaUUQZYwLpVk_5Appb80Rms7VqvLOSoNg>
 <xmx:JFjVXoWdrPprXAnBvMD7VUyzyCJuzNQoRrqhFItDQ_fiMk0hBLnq3A>
 <xmx:JFjVXlSFEEZDdMDlDw75_falkGsOeO9KOXzgnmPhtwjEPBumbjM32A>
Received: from vm-mail.pks.im (x4d0de7cb.dyn.telefonica.de [77.13.231.203])
 by mail.messagingengine.com (Postfix) with ESMTPA id 028EE3060FE7;
 Mon,  1 Jun 2020 15:33:55 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 7b333ca4
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 1 Jun 2020 19:33:54 +0000 (UTC)
Date: Mon, 1 Jun 2020 21:34:43 +0200
From: Patrick Steinhardt <ps@pks.im>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>
Subject: [RFC PATCH 2/3] efi: mm: extract function to add memory regions
Message-ID: <55349f6f2190dbd4d4efce90139dceca202f6cc5.1591040037.git.ps@pks.im>
References: <cover.1591040037.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="2oS5YaxWCcQjTEyO"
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
X-List-Received-Date: Mon, 01 Jun 2020 19:33:59 -0000


--2oS5YaxWCcQjTEyO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

In preparation of support for runtime-allocating additional memory
region, this patch extracts the function to retrieve the EFI memory map
and add a subset of it to GRUB's own memory regions.

Note that this commit also changes how many bytes we request by default.
Previously, we would've tried to allocate a quarter of available system
memory, bounded by a minimum/maximum value. As we're about to implement
runtime allocation of memory, we now instead always request the minimum
amount of bytes and let the memory allocator call out to our callback.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/kern/efi/mm.c | 57 ++++++++++++++---------------------------
 1 file changed, 19 insertions(+), 38 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 457772d57..76f0f6a0f 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -38,9 +38,8 @@
    a multiplier of 4KB.  */
 #define MEMORY_MAP_SIZE	0x3000
=20
-/* The minimum and maximum heap size for GRUB itself.  */
-#define MIN_HEAP_SIZE	0x100000
-#define MAX_HEAP_SIZE	(1600 * 0x100000)
+/* The default heap size for GRUB itself in bytes.  */
+#define DEFAULT_HEAP_SIZE	0x100000
=20
 static void *finish_mmap_buf =3D 0;
 static grub_efi_uintn_t finish_mmap_size =3D 0;
@@ -464,23 +463,6 @@ filter_memory_map (grub_efi_memory_descriptor_t *memor=
y_map,
   return filtered_desc;
 }
=20
-/* Return the total number of pages.  */
-static grub_efi_uint64_t
-get_total_pages (grub_efi_memory_descriptor_t *memory_map,
-		 grub_efi_uintn_t desc_size,
-		 grub_efi_memory_descriptor_t *memory_map_end)
-{
-  grub_efi_memory_descriptor_t *desc;
-  grub_efi_uint64_t total =3D 0;
-
-  for (desc =3D memory_map;
-       desc < memory_map_end;
-       desc =3D NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
-    total +=3D desc->num_pages;
-
-  return total;
-}
-
 /* Add memory regions.  */
 static void
 add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
@@ -508,7 +490,7 @@ add_memory_regions (grub_efi_memory_descriptor_t *memor=
y_map,
=20
       addr =3D grub_efi_allocate_pages_real (start, pages,
 					   GRUB_EFI_ALLOCATE_ADDRESS,
-					   GRUB_EFI_LOADER_CODE);     =20
+					   GRUB_EFI_LOADER_CODE);
       if (! addr)
 	grub_fatal ("cannot allocate conventional memory %p with %u pages",
 		    (void *) ((grub_addr_t) start),
@@ -560,8 +542,8 @@ print_memory_map (grub_efi_memory_descriptor_t *memory_=
map,
 }
 #endif
=20
-void
-grub_efi_mm_init (void)
+static grub_err_t
+grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
 {
   grub_efi_memory_descriptor_t *memory_map;
   grub_efi_memory_descriptor_t *memory_map_end;
@@ -569,14 +551,12 @@ grub_efi_mm_init (void)
   grub_efi_memory_descriptor_t *filtered_memory_map_end;
   grub_efi_uintn_t map_size;
   grub_efi_uintn_t desc_size;
-  grub_efi_uint64_t total_pages;
-  grub_efi_uint64_t required_pages;
   int mm_status;
=20
   /* Prepare a memory region to store two memory maps.  */
   memory_map =3D grub_efi_allocate_any_pages (2 * BYTES_TO_PAGES (MEMORY_M=
AP_SIZE));
   if (! memory_map)
-    grub_fatal ("cannot allocate memory");
+    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate memory");
=20
   /* Obtain descriptors for available memory.  */
   map_size =3D MEMORY_MAP_SIZE;
@@ -594,14 +574,14 @@ grub_efi_mm_init (void)
=20
       memory_map =3D grub_efi_allocate_any_pages (2 * BYTES_TO_PAGES (map_=
size));
       if (! memory_map)
-	grub_fatal ("cannot allocate memory");
+	return grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate memory");
=20
       mm_status =3D grub_efi_get_memory_map (&map_size, memory_map, 0,
 					   &desc_size, 0);
     }
=20
   if (mm_status < 0)
-    grub_fatal ("cannot get memory map");
+    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot get memory map");
=20
   memory_map_end =3D NEXT_MEMORY_DESCRIPTOR (memory_map, map_size);
=20
@@ -610,22 +590,14 @@ grub_efi_mm_init (void)
   filtered_memory_map_end =3D filter_memory_map (memory_map, filtered_memo=
ry_map,
 					       desc_size, memory_map_end);
=20
-  /* By default, request a quarter of the available memory.  */
-  total_pages =3D get_total_pages (filtered_memory_map, desc_size,
-				 filtered_memory_map_end);
-  required_pages =3D (total_pages >> 2);
-  if (required_pages < BYTES_TO_PAGES (MIN_HEAP_SIZE))
-    required_pages =3D BYTES_TO_PAGES (MIN_HEAP_SIZE);
-  else if (required_pages > BYTES_TO_PAGES (MAX_HEAP_SIZE))
-    required_pages =3D BYTES_TO_PAGES (MAX_HEAP_SIZE);
-
   /* Sort the filtered descriptors, so that GRUB can allocate pages
      from smaller regions.  */
   sort_memory_map (filtered_memory_map, desc_size, filtered_memory_map_end=
);
=20
   /* Allocate memory regions for GRUB's memory management.  */
   add_memory_regions (filtered_memory_map, desc_size,
-		      filtered_memory_map_end, required_pages);
+		      filtered_memory_map_end,
+		      BYTES_TO_PAGES (required_bytes));
=20
 #if 0
   /* For debug.  */
@@ -643,6 +615,15 @@ grub_efi_mm_init (void)
   /* Release the memory maps.  */
   grub_efi_free_pages ((grub_addr_t) memory_map,
 		       2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
+
+  return GRUB_ERR_NONE;
+}
+
+void
+grub_efi_mm_init (void)
+{
+  if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE) !=3D GRUB_ERR_NONE)
+    grub_fatal (grub_errmsg);
 }
=20
 #if defined (__aarch64__) || defined (__arm__) || defined (__riscv)
--=20
2.26.2


--2oS5YaxWCcQjTEyO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl7VWFIACgkQVbJhu7ck
PpTWPxAAgWgclHcnO139jCzEdD4UE0YYG7vb8eIJQy14YEyb4b/y6KrR/9dxwEXf
FPDaIGVpqzT6cIcBmtUbpTyhKdl5O8HbspmQmicVAHiEZYw6/YVFYifKRfIvWIdP
+xC70/0YNQBEkEhjERg1wsv46CvERMnTx/lg0CqC/ByvLVkvQ8z6al9m+lOTaNaG
Yw0UP6QKCJE9OENg0sPKLDWhiGCUUsplYCOAmx28+RAFHGTlT6LyjeZJcGr1Rd3g
irbtQFmGII5teT2H4nNK59HWUfMJ+5fqRMSfHwdVQ5WS9OkiHJOJjIB8Ludyblnm
7e9cP4YnuxfEiPwZcve/l1TkRfOIIdpC2ZN1QgwpaSiiZnEgbvxC7yH0Vw3Kj/R6
MGlfC1/xheoiPF0MrtbjZeVlwVsiVVW6nYsCeoFRU2k3KIu7qnlvoVKHEH/9Vz90
4e6kUTUGwwBTDzW2JLHVQZJxMnZIKky0IE+7O0tP8ZH2B/7LHzeF2fGhh6PkZsib
AlBT1quPKLk7sK2OLmlD470hSte6MyffXY7M6aKaz3MrOjXqp00EbcucFrUsl0DN
IYF26ewUrBvbjSAYjr5QY/sswcGPB7Xx7BfZjzX+1ZAHkfcy1ncMji19EJ/HYnVB
cYpqSiDKNE9zvGJ/6Cny6wHUUkE8t0/VJQveWlQf9fi2I16H82M=
=bW8b
-----END PGP SIGNATURE-----

--2oS5YaxWCcQjTEyO--

