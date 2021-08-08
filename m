Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mCiuD-0002Vd-R4
	for mharc-grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37174)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCiuB-0002TL-EP
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:55 -0400
Received: from out5-smtp.messagingengine.com ([66.111.4.29]:49255)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCiu9-0002ci-EH
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:55 -0400
Received: from compute2.internal (compute2.nyi.internal [10.202.2.42])
 by mailout.nyi.internal (Postfix) with ESMTP id 3038B5C0099;
 Sun,  8 Aug 2021 09:31:52 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute2.internal (MEProxy); Sun, 08 Aug 2021 09:31:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=l3GdGaC8C+2pSwbqI7D61t5PqpD
 RwXVM3Dve4UulCk0=; b=LhlSRZJPPNgaxB7Aha3LEKLyk4hnEyfD9+pJwK3BmP2
 0g0pnY9B1LEaByOP3veYFnwJE390lpNjeEHEnvMc+37RLEKXm/5uaSjOaXI763Qy
 16ysWjV/rPUQMsfcCJDFmwz7klIhDriz6FiaNQ4RwQCyum3LhQg4h50fNccocOI7
 SMMFCdvNrNXTDcuYxkicT0nEWXhZfN0DSHnIXD+ubPcyB94PkEZQi7KK/prna8Gc
 8WzTA/q/Nj0SIPILwOFlBRGRIzgfK8fRY0BZk335h+UhYMdLkFSh9EObTbLq0EqZ
 vMLrvGWY/j98TjD/cTnPQbt0VOO7SKz5lONgloFmqPg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=l3GdGa
 C8C+2pSwbqI7D61t5PqpDRwXVM3Dve4UulCk0=; b=gWJgDKNbQZFA4JeZpPuZ72
 H52E7B5UZJJecCJSnS9BJN1+L2gr0rIh6ZAjEI0JA61wach2u7xuJ3oWkQdK1myw
 VWY9Hb5ldyrBivUJ4Atuk5Jqt1YWx0kyW8tAS3BZ2+wWSQo4KPHrubnkXYaFEplr
 wHWOPub0Z/CufW9bwtAeUqFi0cj2zepgTx0rs+HnXqGIorM9w66Y+sQ73dJldthK
 dB1wYIkcpbjXVNmljKMgLLqPBjeksUwCHMhGabQqlWjiEvWIlnC6PsBUov/JmLks
 mNxs/32i7k+vMYWL19FaSnAU39cIqZRol1EnL0rqicdh2jLawXfsSuNqtyLpwOdA
 ==
X-ME-Sender: <xms:x9wPYUHS8ENGz7muIPavj6GW9NbORHyyfOqFcmPD4Gg9GZfAKJavng>
 <xme:x9wPYdUHUsRWhUqtBGDfRj5h0P2zYOxKp0CXI_SzSiH0hZMNFKkcDHw3LH16MpeEW
 QbNjbZa7PtSCUU2hQ>
X-ME-Received: <xmr:x9wPYeILsy_3ie0NG80d5Oykw7SdOaUVQE1Z1WEukuKCDBjA4cAnzZInP6hA4TX8Me8cjiBezWaxGCdp-5Mn-5csmMjGMCysagtDmHDTVzN2M9-QLLz8Bg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrjeehgdeihecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:x9wPYWGHJGFUSNtLZReLQzS5Y7B3zuCHNZGPcRZnZ1OfgbBeZQmvdQ>
 <xmx:x9wPYaWO3lWvSBD3hR3mOekGjqDVXEtoGl8iVQotICsWS11Kba6a5A>
 <xmx:x9wPYZOW7ZqDLquUa6-jRR8Oc0dCA4ck2fKf61GZZIBlqxudQ7HjXA>
 <xmx:yNwPYXjr7CHxIX7v_xBpWPXraJ95_F1pOMtNri6iaWuAhXXlFH3mNQ>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 8 Aug 2021 09:31:51 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id d2826f16
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 8 Aug 2021 13:31:50 +0000 (UTC)
Date: Sun, 8 Aug 2021 15:31:49 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v2 3/4] efi: mm: Pass up errors from `add_memory_regions ()`
Message-ID: <ff7e5be9f3b9ebbd1df2e6df0ae1a071ea54acf5.1628429274.git.ps@pks.im>
References: <cover.1591040037.git.ps@pks.im> <cover.1628429274.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="LJy1yserQZ7Qp1z/"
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
X-List-Received-Date: Sun, 08 Aug 2021 13:31:55 -0000


--LJy1yserQZ7Qp1z/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

The function `add_memory_regions ()` is currently only called on system
initialization to allocate a fixed amount of pages. As such, it didn't
need to return any errors: in case it failed, we cannot proceed anyway.
This will change with the upcoming support for requesting more memory
=66rom the firmware at runtime, where it doesn't make sense anymore to
fail hard.

Refactor the function to return an error to prepare for this.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/kern/efi/mm.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index ec64c08c0..376af10af 100644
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
@@ -609,9 +612,11 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_by=
tes)
   sort_memory_map (filtered_memory_map, desc_size, filtered_memory_map_end=
);
=20
   /* Allocate memory regions for GRUB's memory management.  */
-  add_memory_regions (filtered_memory_map, desc_size,
-		      filtered_memory_map_end,
-		      BYTES_TO_PAGES (required_bytes));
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


--LJy1yserQZ7Qp1z/
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEP3MQACgkQVbJhu7ck
PpSDrQ/5AfR1H7iRqdmcsll3SfOJciVn8e5HqDbS0QJPLTCgWrcULqVEUWJ6xxjP
9derCeK6hHJsqF5+/vtaByoYHVRXuJjnTa5VT5Br82Qtu4x11OiMaG+uYdWLqOZG
c/Bw+CyD40XpK5dvmagkYxhgk0RWDqwstcR/Dv7LwDRWQwXNFRBenUzLjmLx5lHR
DIXffjslbcwCByyH+71zNYwWi0cFEA0wYOcAEFN2lPdYjBXxaQIsh8N3gKqr+Qen
iItulcuGNp9LqfyWwM2BtJeI58Y7OXxVfKQ8hpgozycNPyV/Co/bMuNgYl2t/887
WYdEbrvEiESXT+nVa0jq0bFMgXFu7joeblexgwSSgCqvm1Ua1CfEuyIURD5re1uG
b+/pq12JWLdP9Rxa7SBZp9H4JjCLwUpHwFRrlJeBSIP3P2Fklcf88lFSSwFJXgo8
6QTOZyoOmE7LeD3PKUu7pap8d+dUu9VapEMU0fkO3ICG7tBJ1i/+DZXgkJau8cHd
OCU5tPLn4n6SluYlH6vSjLO51fmkEeOcI2OKcmPfO1qjwFev9wH9evM8X2EjV61H
POl7VRjXyVqkKA4yPNXpGE7qNrUU2CM2wbWHB8m+9R98wvOHvwzMlK5yD3uJ0Dgo
F3my5AYOSrnn8Jjq/E74OlzaGQvmWN9ZJdzy60t642lT9Q3lAKo=
=YEtD
-----END PGP SIGNATURE-----

--LJy1yserQZ7Qp1z/--

