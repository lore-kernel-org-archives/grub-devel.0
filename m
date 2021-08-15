Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mFE17-0007p6-4v
	for mharc-grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39104)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mFE15-0007lI-UL
 for grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:23 -0400
Received: from out2-smtp.messagingengine.com ([66.111.4.26]:32867)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mFE14-0005Kc-B0
 for grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:23 -0400
Received: from compute6.internal (compute6.nyi.internal [10.202.2.46])
 by mailout.nyi.internal (Postfix) with ESMTP id DA17D5C008C;
 Sun, 15 Aug 2021 07:09:21 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute6.internal (MEProxy); Sun, 15 Aug 2021 07:09:21 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=LJttIi0OfwDw/yegNYpsWm71dYP
 Pnl+3pzVHLTApSkU=; b=KkCQURwLrNIcxWYIH8iBsHEPwLcfxvZM1mHBu9a9hOv
 W1dM/+G5uq7t2PT3ps8oe8eMnHn5S1oIHXOCP+Z6ijZ4j/dfSLmIrDFCd4YWKx/+
 NK++DAvwClk3ZNchIgu8OhzOTPnakEZvevxQvkG7AdqgbQLXNh3P1Ypv5NrDNVkX
 +qB9gtloTH9I7ACxR3mndSEuEY/+PVdDkZsKPa1o7kf0DkXrS0ab+dxmOF/7FAPE
 3MIxCp6n1u44bRR+4CwSCwdcblApi6TglDnjKtrkCx7P8pBIzXs2ynhhcZKjhdqG
 Lyd97mAESGInH8G6e8U5T7hKEmdven+wTyDEb5BG7wg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=LJttIi
 0OfwDw/yegNYpsWm71dYPPnl+3pzVHLTApSkU=; b=HGzF4ZFnOWDH1ZEO7npyhp
 gwBjtZ+bO0rvur9kKw1FLyKVhOhE0hcoy8CHTjcpzjJhSkSWdu1OLyNs+KzcQgCF
 +wYE+vNytlptdmYpn/7eW0niZg9pg9y2wIitUQ9tBnkAFS5UHLKJuWCJDNvSJgWM
 O1HCcdKDI77JNsULSVvLixSIgIexXKau6L4mmUBmmok0MWbYO37vgiFCTStKuQ9Z
 mQsO/A0wq1GMgj0fHn4VmtWfYjjQAqqjk7ojhYwC2DTR5UMFiZG24uVFKxpBSNBC
 nznyfp3dX6dstQI8eNds92GhwTrxnaRA/9uOYLPLCGAnEa1SyrNuyPEMWlnMcLqA
 ==
X-ME-Sender: <xms:4fUYYajGyx5nMspctaow-B2aW0BtEjMjXgOW19X2sp55gbg2j3H48g>
 <xme:4fUYYbChFEwNc0ULPW5xfoY-cyQJrlnYytaen6S8wAnHrBBZ0QwLno1_bGA3BBYUn
 8fNr7u4k3pIBDYU8g>
X-ME-Received: <xmr:4fUYYSFQrZN-cZom4MPv-nUTDt9lED1sVPBT9n9GhaRojlO6DI18eneKnonxs-KOoNrzgxJtWizRBGT1ndUbzgiTTgLBcfGcT0Nsbzik993LHSZI3SK_4WE>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrkeelgdefiecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:4fUYYTQwGFh3-LIrsYidXPBDVGE6lf8388Ka_LXTBz8fvZIly1HSxA>
 <xmx:4fUYYXwCzwGmZqppiABMXiKANPz6lj1xhcuRLqw6NKtH3dcjVVgHMA>
 <xmx:4fUYYR4TlhSp3JRCOEvaWQXv9nsGVYfwDGYYI7m4-nioxEc5st4YDQ>
 <xmx:4fUYYS9j8er4Dne1MbEkHDk3qp4KAoLMrRVIqVj-IRaHwUhb9U0wXw>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 15 Aug 2021 07:09:20 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id f976f0d2
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 15 Aug 2021 11:09:19 +0000 (UTC)
Date: Sun, 15 Aug 2021 13:09:18 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 3/6] efi: mm: Always request a fixed number of pages on init
Message-ID: <5da49ddf13a5cef50c62a57a9948a1d5ceef4889.1629025332.git.ps@pks.im>
References: <cover.1629025332.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="nyrohpcrba9pVyjZ"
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
X-List-Received-Date: Sun, 15 Aug 2021 11:09:24 -0000


--nyrohpcrba9pVyjZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

When initializing the EFI memory subsytem, we will by default request a
quarter of the available memory, bounded by a minimum/maximum value.
Given that we're about to extend the EFI memory system to dynamically
request additional pages from the firmware as required, this scaling of
requested memory based on available memory will not make a lot of sense
anymore.

Remove this logic as a preparatory patch such that we'll instead defer
to the runtime memory allocator. Note that ideally, we'd want to change
this after dynamic requesting of pages has been implemented for the EFI
platform. But because we'll need to split up initialization of the
memory subsystem and the request of pages from the firmware, we'd have
to duplicate quite some logic at first only to remove it afterwards
again. This seems quite pointless, so we instead have patches slightly
out of order.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/kern/efi/mm.c | 35 +++--------------------------------
 1 file changed, 3 insertions(+), 32 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 9838fb2f5..4d276bc87 100644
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
@@ -583,8 +565,6 @@ grub_efi_mm_init (void)
   grub_efi_memory_descriptor_t *filtered_memory_map_end;
   grub_efi_uintn_t map_size;
   grub_efi_uintn_t desc_size;
-  grub_efi_uint64_t total_pages;
-  grub_efi_uint64_t required_pages;
   int mm_status;
=20
   /* Prepare a memory region to store two memory maps.  */
@@ -624,22 +604,13 @@ grub_efi_mm_init (void)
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
+		      filtered_memory_map_end, BYTES_TO_PAGES (DEFAULT_HEAP_SIZE));
=20
 #if 0
   /* For debug.  */
--=20
2.32.0


--nyrohpcrba9pVyjZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEY9d0ACgkQVbJhu7ck
PpQn3w//WJu1uNsOVPLPU6TPLWVvEuPApH97bUrMjNnvzNYbPlR82ym+u+zMGoJ7
Es77CEqgMDhCOxdD3oEi9PMZtXASgnw7uGKJycdGZOObzGBu4IZ4ZWQdWVfwlIZp
4Qlc+ROTQoEWyLWpB/mJwrcXX8ILOdeRSX071zfHhJNcauEWMKEE88M/HH0VxCeT
ZHGrmSzBE9gu3HQ8kir9wibroBeI4siW1feR5PWDmp/3R96z5MKN2xyy6BkH3Z0M
sbl7zrlSu+NSnsmLzcH8oyfCBI+2soXgmGHQ1QCY8v8rbNx77sXKxTZniK7lH70Z
X+0pcRm8aEYaT4ReWAxqJFykMn/9zfX4XRqEUBXTK/vWzSB4/5v0RLiUftvLfl7A
Du8w+mocoOELAwCi4+VydHO9jUMnHJAlR+HAazd2jifi9jWsU7gxkD7FO+zFlble
Eq5XFRgKzYmDHzPbD3udEH1+8792eGa0BjXwmIGpvFYfHpo4Jm24obykVVpH2m6j
be99L+9A7PIxUg3GB6RAerR2Lc6a+nPRC47Jrp63BGtQ7SHPKCY7lzvw7q0nv0d+
FmlcXQvOoeQeUNUzCaEmHaRP/WKSeeKL86Rp6pUIOXho6ON5llwSexJYEJlWA6rj
p9wPIz8BA0iHFMix/Ch9DmUg1BNIE2vGaf+qhPmPNMF1ZFonbl8=
=L7Ky
-----END PGP SIGNATURE-----

--nyrohpcrba9pVyjZ--

