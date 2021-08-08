Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mCiu8-0002RJ-J0
	for mharc-grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37160)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCiu6-0002PK-9H
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:50 -0400
Received: from out5-smtp.messagingengine.com ([66.111.4.29]:40209)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCiu4-0002a7-Io
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:50 -0400
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id F095D5C0121;
 Sun,  8 Aug 2021 09:31:47 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Sun, 08 Aug 2021 09:31:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=3u9wA49l3z+Gg4T4FwEiD6FoErj
 7/kBamAIqRR7lE9U=; b=SXfQnqWsTTV6Hx1UtUsEqrFvCmJJRFMTd2PbU9BWdVU
 MzeYNaEiQ4jKBehtaORmRgEuoscpvlj+8Nddb1EMXQwbKmrgBNok7bDlLgOo4wMh
 QeNN4mZtZ37U/7Xji0ADdYVeApV8iZQpqmOsyhPL1FpJEhMRnLoZg4DKqoNXgXsG
 hhd+QCBndzXafBpk+BhQuxbkS6j+JCXEB5SPbh2SzxKEZoMbnxx1j0z0RqexrbnC
 H0V++Fc413qpAyVOq6GRhYvyH2UKv/ThT0oBW9f0vfiAO2Jk//zZP0aMUgjxtkGU
 5d/8uu1z1BX/xE3jU/KBh5j/L+POtgCCHwWPAfZbKLQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=3u9wA4
 9l3z+Gg4T4FwEiD6FoErj7/kBamAIqRR7lE9U=; b=Mli9tiNXwwuhl2pGz0r96m
 tqm+SNq9WaUc6JWsClLhKRJC7hcC1UVxPl9kqxzB+RGJBJ/Zo24eI+6znfJZ9GpN
 B0toEtE1MCJjIGXI+1PkTor8K8OG63a1STSnBR30blUYSgVKuWVsYKMySIHjopE9
 eE9AWtMzt0q4K9hTPm6blK8De06QsVPW6pipCy2+KISUXF3rQl48+KPT1JWc6Lu9
 Jy/zOuI0RIFlUqeagf9NgSFMnucMa/T4kfGaHXSCWAtMwvDBSdjMDdF1bO2ZfMLx
 m+djL/G+1YNFqqINtPyFaxwKr/tZhGHWqGaH4REMnwaTtCokDiOU4faKR6B54W+w
 ==
X-ME-Sender: <xms:w9wPYQ9a-f7srBJZXbKUgBTJ3zXkS5fVW-imjO0DZF44pDF08jnH3Q>
 <xme:w9wPYYvu3uYjTfiqmUqZtVlnO7nlgzneTf_5cQGBeMF_oHnDe3A8-hnMc9X9BPmhX
 N5QYMRXVd6D14Vsaw>
X-ME-Received: <xmr:w9wPYWDLwAB-6QCcXCkz8Kz8_vRJJ46nqh77oIkUgIQ1D1p2tKPhTBWD1u1Z50d6YCn8HMvpZ0KVKKtaAsushzPCsNy-EedFa0xh_WhQCreV6GK2XuV1DQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrjeehgdeigecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:w9wPYQdEMopxO7Y1MR_u7tRWP-Xi9OVcR_WG8gm4DZTK1KG6SvloIg>
 <xmx:w9wPYVMFPQUBf-XGwjxPwrneZ_CZGg1Irb9pIyUE6HQHcspchnPmCg>
 <xmx:w9wPYalyLnEtFh9DpFOZqXfsJXA2KkFBrX8K3isI1KFFLCRRkb4moA>
 <xmx:w9wPYeZJ9qEu5Ev5mbcGN0dPeFhQBDpAq3Rm1ZEwN158K0RUfZYSKg>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 8 Aug 2021 09:31:46 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 51ce831a
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 8 Aug 2021 13:31:46 +0000 (UTC)
Date: Sun, 8 Aug 2021 15:31:45 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v2 2/4] efi: mm: Extract function to add memory regions
Message-ID: <2a9ccee9e6da16153f6622ce3890241faa402263.1628429274.git.ps@pks.im>
References: <cover.1591040037.git.ps@pks.im> <cover.1628429274.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="SkXY1lThX0/0tmfU"
Content-Disposition: inline
In-Reply-To: <cover.1628429274.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.29; envelope-from=ps@pks.im;
 helo=out5-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Sun, 08 Aug 2021 13:31:50 -0000


--SkXY1lThX0/0tmfU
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
index 9838fb2f5..ec64c08c0 100644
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
@@ -478,23 +477,6 @@ filter_memory_map (grub_efi_memory_descriptor_t *memor=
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
@@ -522,7 +504,7 @@ add_memory_regions (grub_efi_memory_descriptor_t *memor=
y_map,
=20
       addr =3D grub_efi_allocate_pages_real (start, pages,
 					   GRUB_EFI_ALLOCATE_ADDRESS,
-					   GRUB_EFI_LOADER_CODE);     =20
+					   GRUB_EFI_LOADER_CODE);
       if (! addr)
 	grub_fatal ("cannot allocate conventional memory %p with %u pages",
 		    (void *) ((grub_addr_t) start),
@@ -574,8 +556,8 @@ print_memory_map (grub_efi_memory_descriptor_t *memory_=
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
@@ -583,14 +565,12 @@ grub_efi_mm_init (void)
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
@@ -608,14 +588,14 @@ grub_efi_mm_init (void)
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
@@ -624,22 +604,14 @@ grub_efi_mm_init (void)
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
@@ -657,6 +629,15 @@ grub_efi_mm_init (void)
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
2.32.0


--SkXY1lThX0/0tmfU
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEP3MAACgkQVbJhu7ck
PpQqHxAAjYNo0xDfWdC2NZuUJ/Bsf3HOW1shHBb+YHffxd2ZlFRlm8tAKBf/1RqG
ReYPky/5qhl6ePbp83gA6jEJ1yrsN7BFEUvCJoi7+sSXKSrHTKYetr08RelSyEZe
Gh6Kn+dOzCIvDBbpmgOOzoHTZUj6XBgkJ5kpCYanCjpdmRtIgws7hAzQgKt3gqd3
4mNXHKvD3RG1+UTqcqzJVVUFbcFLIf99Gve+OiuNLTKpYR0wR99v8oIHtgG3bwpU
M3QWh04ius4Lg7Fc+aseQhDMmXlxw1TsNMfMe05OmKIN5Ky1jShnWMG45QYtFgt7
q2MpY2An0DbYyW+AeN3d+O4ZBabr7/Ol0rrJiMO4gjcEuS/V/j3/FPdaKnpvliTr
qSmCJ14FN8YclbkCmsYhKYqqVwz9MynDEXCL7k9iE+XVjlV7ewyMjvHOjP1LZL/D
4Xq+DCe/hWgLOh3P6ZkJI7YR95y95xeKzveMJTkzuHCvj3qgEi810devxfJUV6Qq
u+K2sfnJtMFlxWOoN6G8gID3hPuLlyKp9scQTkdv1tmEb1o6IaTLkn9CsuCVTsav
k1HSdx4G0mnngOACQrLpo/wkpsCGMNjDPxffGCmqm7e4d+jP3J65JtPwXnu5lxAr
gYhfpg7Io6b7L536GjSENLQErCy33K6qgxCNc7To74qlhES58ic=
=RdCy
-----END PGP SIGNATURE-----

--SkXY1lThX0/0tmfU--

