Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mCiuF-0002Ya-3E
	for mharc-grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37190)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCiuE-0002WP-61
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:58 -0400
Received: from out5-smtp.messagingengine.com ([66.111.4.29]:36753)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCiuC-0002fh-Kp
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:57 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 2FA215C00D9;
 Sun,  8 Aug 2021 09:31:56 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Sun, 08 Aug 2021 09:31:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=58aRQucOgQ1H2paWmpsPidxidAh
 DhkG0qx6vLXhmzjc=; b=EeAbZXep8Z8ihlK+TKpbItsEIEGOBPMsbHPEeaqbAY5
 5koZgoPIkbRCIzJD1MjwoyUxGyQXEpev/H1PgEzqibTmNrztufo2nzUTcc9u9ffp
 Jq10ZuQ0bGaWe/MH9V2c2ZOR9HIXZPTKnklwDm2OwslSEdxwJkEYupVcNIH+ES5t
 i0ZX/HheRi2Uh0JrW6y5d68eJF3ScTfBmzbxLd07sm0UP+xv+rRN4aHBtw6NmPDb
 DjtnuZaabX8Wp2yNPZKlEd+82kGSZBnJ5fR6zAbAiHEDEDExi47TQbPX0x6i3EYI
 8IwjWmnfAK/KvuNnzL9kWVJbZ1cKBJdDpr9h6GAW4Gg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=58aRQu
 cOgQ1H2paWmpsPidxidAhDhkG0qx6vLXhmzjc=; b=iQQKgsSCekpIUVO/Oi5mUG
 xqYd8Fe59RUW3d6B8ptnmTEJoZqmTFbxXg1onE/eOAzBECITzvQVaXxPpAhHTDIJ
 yL6BblMwa5uZrYD6U1P8IFcG8zD1R7GSgMzXHxJR4qvYavXJMOAz0eyqspEeHUyc
 mPXVwGStwXqKKGpnL3By8sHJrhr9/yAKKrgZwku4tRqCkiyTSjmzumxm2HgArH3c
 Lr98X+GIgiVREBlj4KF+ERxn40K5GIk5MfuB0aJRHXT1FiK+r8vtkLNnZNh3SfSM
 02DeeGPFtMSsIyZ66c9zWu4pgv23XiRDIYD0KQajp+gVAUKh/CxcJvqEwd2xeadg
 ==
X-ME-Sender: <xms:zNwPYYfo8PmiNJuYzEUwrO7QQmgyaajjirKRIt-l9S01jH3nWlv8Mg>
 <xme:zNwPYaNn5pJCYZWsj8nrPiDFCQ_w5rshAphaMeSuSjBOZ6i4AdFMwGNS0yJHGSPuU
 UeoO6EkTs97lv-J6w>
X-ME-Received: <xmr:zNwPYZjq2mhLQadKKz8zTPyCzXNDfdCSWz8BgGKApSW5Ycvq1mdkZJKSdyLfDMnF_ZtH9-zJcWN1cPWw6GTEGaVOwlu7mn_XWrNmq34Fg2TxC3hc3f24zQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrjeehgdeigecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgepudenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:zNwPYd_e_ayn3nYhvWdOET-YKkzG053lbVwsoeKEFC-dh5DUK6iCcQ>
 <xmx:zNwPYUsDLNKHgRgOVlZ3DCf9_lv46N2H-_BKZOz_OSxB3OOfzvWf0Q>
 <xmx:zNwPYUFlvZvM16fyQ_1fRKc0yWjmOs0Ae9H8vKzAGVHhNYURE3Q7Yw>
 <xmx:zNwPYd4OWjlWJFC-AzV1DabTenykTLY8MYlC6KyrHaTQxMZ974Qw7w>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 8 Aug 2021 09:31:55 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 1408610d
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 8 Aug 2021 13:31:55 +0000 (UTC)
Date: Sun, 8 Aug 2021 15:31:53 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v2 4/4] efi: mm: Implement runtime addition of pages
Message-ID: <a27f5b047d84a25665f5487f17f7ef9d1722bf01.1628429274.git.ps@pks.im>
References: <cover.1591040037.git.ps@pks.im> <cover.1628429274.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="3wpDEm/tBSL351ZK"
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
X-List-Received-Date: Sun, 08 Aug 2021 13:31:58 -0000


--3wpDEm/tBSL351ZK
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
index 376af10af..bf7102f9c 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -482,7 +482,8 @@ static grub_err_t
 add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
 		    grub_efi_uintn_t desc_size,
 		    grub_efi_memory_descriptor_t *memory_map_end,
-		    grub_efi_uint64_t required_pages)
+		    grub_efi_uint64_t required_pages,
+		    char consecutive)
 {
   grub_efi_memory_descriptor_t *desc;
=20
@@ -496,6 +497,10 @@ add_memory_regions (grub_efi_memory_descriptor_t *memo=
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
@@ -559,7 +564,7 @@ print_memory_map (grub_efi_memory_descriptor_t *memory_=
map,
 #endif
=20
 static grub_err_t
-grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
+grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes, unsigned flags)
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
+			    flags & GRUB_MM_REGION_CONSECUTIVE);
   if (err !=3D GRUB_ERR_NONE)
     return err;
=20
@@ -641,8 +647,9 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_byt=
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
2.32.0


--3wpDEm/tBSL351ZK
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEP3MkACgkQVbJhu7ck
PpRR4w/9FzhkH/nDCFjA67qTYnsMwocYlzPkcXlKhwY21RjPWVmnvIIdWClGBqVy
EHgL/ZXRFNYj37HI/+fIl1H+ex8wIAmLEb84TS528b6CtsaUis/5EaDLmL34hX/y
VDAdLK5CmXn1ux5sY6VPlVSFkm3yUgMBTzdFxz/99hj9YMFf7BjIn5RfLj4uhe9L
nnkmYuVmKaUyVhn1FYRiL2lOQvAV459usIlhfezMZL3ijtNBcoQhyWndP3fHaBSU
CaLQF41FSN8c8VeYV2Ztxofx7pYCnabiZSdqAXuFd4REJhQpE1qYHT/rSOMH/PrA
NmdDZV1v7bS4v0bLCbJbqVQKyDeEZ1xIJ/cEjix32aw6InCAm4D0vtVvBNt7e6Uq
QZpQC4HBad/e4CdrwOV2Fn47kN8XYi6Zvy3N7UnLw1g3n5GQgbdLp/VciQWOVu3w
oNVYLSMYEv0a8s1tzgysc1vEVfEFt9MSnFWKUxY9esUxDJJS25DI8NOEekjTm6an
9LoCZNmEunG4xgDv6IWUmc3CnhcZbORRIQx+a4MMA6RITMA+o3TsPVjew54ou2XY
jdcsrr5nJb/FuXWTzInfMq6g6FTK62/vH5E5+2PaxTPgqHK8RPQyIcCotTubDrk4
hUyN/pZIdM86ROvt3VOSbvWGXFmLBCOoC3h7WJg5uJPK9d7X5Hg=
=DPDn
-----END PGP SIGNATURE-----

--3wpDEm/tBSL351ZK--

