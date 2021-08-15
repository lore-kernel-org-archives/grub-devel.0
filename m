Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mFE1A-000810-CW
	for mharc-grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39124)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mFE18-0007vw-SZ
 for grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:26 -0400
Received: from out2-smtp.messagingengine.com ([66.111.4.26]:46477)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mFE17-0005OW-9x
 for grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:26 -0400
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id D41695C0109;
 Sun, 15 Aug 2021 07:09:24 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Sun, 15 Aug 2021 07:09:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=OlcaSqcqmpvvDS7smi/H1HJZ1Bw
 N0TNw7cVstpufD6I=; b=qIk9EZ7s/h2MMvP6URmIH1tmwoyxKNwI7Q3lAyH3N89
 1bPSu88E8SV87rZtzSTR/wUFG6at8mylPDVhgZeaxKZjOasaLBntUzQ/RDu3PGZD
 B+rt1VYh/NB1HaCxGmvP39tS9OtE+6D/mQ+LuJU/n8fhPJRQyzosF/7wZpdHnjyg
 YLtyJMz08Zx3D+6zUS2UPtNtWoqUgteh+w5jaMCzk0qLZrsZtY8wd8Mrp8PiJVqU
 03Nd+5vP3Cdk67HOHhMh9uKRoByNHMRm10ik/K9BQEQCqz9t7VP7uJZdxKvV8R8J
 B0IuOFfE7X7kBpriRmZPbEHHxtRNf0YXfIZPDx6T6jw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=OlcaSq
 cqmpvvDS7smi/H1HJZ1BwN0TNw7cVstpufD6I=; b=Zj0DvSmtFapzdQjZSAOku1
 7I3I3E0O6NjTyP8/DntQ+iB2+7TMZKxDGH3iYQjtiDjhNojk6j2FXoGcUke++YlM
 FRDtr2dhPQSIT1a/qOUXP2AjvNRb8vR3N+2BAwiXKth0tOJ6B5uiNa6PeVd0BQaL
 i5NbQHqm9W/ZcGrYqF8xlbNWawuNRomX/qlj3i8/uxtkvRufjoapUmAy/ovaC/eR
 IXqp+krjcVm6PLbzMK/1w2Vb2MhvJrNiRJQfYF7sBTHVgp4ZhVse9GlhYluYeBaV
 WwCQjd4hikTWra/pLcCVhtVP+dfnQPPck/36L8WodI/rHfd+j32pIUvVWAH+jYvg
 ==
X-ME-Sender: <xms:5PUYYS5Zy8rVJH2qTyYnaEwmHlGzlMSrPvkYvW4U1v2XYptDGvqd9g>
 <xme:5PUYYb5oEm2fmTNKYN3tynGc1I0X_4UzxkSye0pmet5snGnxPq9gRDCaY5Ujf1EkY
 JuaubTf9Cdea_L-oA>
X-ME-Received: <xmr:5PUYYReleUX5UD4anCp0E97vjmQ7JrEItAi02V0yn6WzLo26ykDAvG-SvtlyI9B2MSob8mAxuBkxDOuuYQ7REBMuWBnUSNSSJoYHSuTwYMXWuRZ7BkPRiN8>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrkeelgdefjecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgepudenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:5PUYYfJgNUcUYJTQPMK1GJqKwJK_q-r-rD_avEd_TK00BTIZOReJLg>
 <xmx:5PUYYWJ3L74_ZM9NaVNY2xnycphhFTTNeTi4H9nuxuCKwLIMRawSeA>
 <xmx:5PUYYQx9tipoe-mfh4XiokTkUcMjcg2Ui3zjaJZamRn9S629cZl40A>
 <xmx:5PUYYdVOOduPsk8YkY9W1M6rTxLKU94MMJ5m1UCkRbN_-n05CZy1mA>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 15 Aug 2021 07:09:24 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 38dc9764
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 15 Aug 2021 11:09:23 +0000 (UTC)
Date: Sun, 15 Aug 2021 13:09:22 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 4/6] efi: mm: Extract function to add memory regions
Message-ID: <7b2f5fcb5c2ddfe16e1aa7b45c5caf5e9fb50b4c.1629025332.git.ps@pks.im>
References: <cover.1629025332.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="nUsHfzbyGEP8sUW3"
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
X-List-Received-Date: Sun, 15 Aug 2021 11:09:27 -0000


--nUsHfzbyGEP8sUW3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

In preparation of support for runtime-allocating additional memory
region, this patch extracts the function to retrieve the EFI memory map
and add a subset of it to GRUB's own memory regions.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/kern/efi/mm.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 4d276bc87..cfc6a67fc 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -504,7 +504,7 @@ add_memory_regions (grub_efi_memory_descriptor_t *memor=
y_map,
=20
       addr =3D grub_efi_allocate_pages_real (start, pages,
 					   GRUB_EFI_ALLOCATE_ADDRESS,
-					   GRUB_EFI_LOADER_CODE);     =20
+					   GRUB_EFI_LOADER_CODE);
       if (! addr)
 	grub_fatal ("cannot allocate conventional memory %p with %u pages",
 		    (void *) ((grub_addr_t) start),
@@ -556,8 +556,8 @@ print_memory_map (grub_efi_memory_descriptor_t *memory_=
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
@@ -570,7 +570,7 @@ grub_efi_mm_init (void)
   /* Prepare a memory region to store two memory maps.  */
   memory_map =3D grub_efi_allocate_any_pages (2 * BYTES_TO_PAGES (MEMORY_M=
AP_SIZE));
   if (! memory_map)
-    grub_fatal ("cannot allocate memory");
+    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate memory");
=20
   /* Obtain descriptors for available memory.  */
   map_size =3D MEMORY_MAP_SIZE;
@@ -588,14 +588,14 @@ grub_efi_mm_init (void)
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
@@ -610,7 +610,7 @@ grub_efi_mm_init (void)
=20
   /* Allocate memory regions for GRUB's memory management.  */
   add_memory_regions (filtered_memory_map, desc_size,
-		      filtered_memory_map_end, BYTES_TO_PAGES (DEFAULT_HEAP_SIZE));
+		      filtered_memory_map_end, BYTES_TO_PAGES (required_bytes));
=20
 #if 0
   /* For debug.  */
@@ -628,6 +628,15 @@ grub_efi_mm_init (void)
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
+    grub_fatal ("%s", grub_errmsg);
 }
=20
 #if defined (__aarch64__) || defined (__arm__) || defined (__riscv)
--=20
2.32.0


--nUsHfzbyGEP8sUW3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEY9eEACgkQVbJhu7ck
PpToNRAAmgY8k/pUck1W5suQpoJ3Ck6Kxuh6IUodllFPZskfgMAsddwHnGZCyqMA
rQhxvAizZyS8yoeuQyNeWZQT1QA66XgZNJ7V1jO2Yr3o1fZ4SkNs7pszZbgdfU91
1koyjg070O7CsdJZsOstCw9BbfuJxb6cfICZzcJjKC1ecOPKsHUzbH8V03IImnes
dBM/VGoGXvazBg7eEVA6O6OvtpCtftHrhokdTDDL0dfhRNf9ps/FDI1sddmycmex
0GBljoPIT7ymCxJ0UxSHotwMExm/odh86jfihcfhWGh16MeAYTaMJIl6Q6RaK9jr
Gzdn65ZHHB7kUAt3JEi72oYw7tnaBOX8wcWe/vgp4XJ8d63T5E44svzUxetS+BvQ
hvuASM2hciIo4Pj33v96rzs9cth549DsBswra3yJlrTKZzyIcDLbGyuCs+cpa1Ek
02I0vlTbZLTAh86vGHESKmLaANDIxzh505fY8unQ61xe4SgLNa6B3Nf/KkwQh0uY
ceClslAq1WgLwoDMeyvCIGO4W7FGvoirH36CXgfOYVGiL4SsZ58FsGNO+7SS7FM7
68DpuvpzxMUPTD4YOpNE7VIZV59S0/9g3+yL+fcn229jaCzbo48PvBfOUUyYBqw3
onAqs5TQhn0KS+5zrm1ORnGjN5IXjxu8c+FPm9JGYLw+o6DcwBE=
=8bqP
-----END PGP SIGNATURE-----

--nUsHfzbyGEP8sUW3--

