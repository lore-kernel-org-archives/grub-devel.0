Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jf0Xr-0004io-2B
	for mharc-grub-devel@gnu.org; Sat, 30 May 2020 08:24:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44666)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jf0Xg-0004gP-CG
 for grub-devel@gnu.org; Sat, 30 May 2020 08:24:48 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:43295)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jf0Xf-0001PO-HF
 for grub-devel@gnu.org; Sat, 30 May 2020 08:24:48 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 1CD505C007C
 for <grub-devel@gnu.org>; Sat, 30 May 2020 08:24:47 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Sat, 30 May 2020 08:24:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:subject:message-id:references:mime-version:content-type
 :in-reply-to; s=fm1; bh=hWlPxlAZhGz490QzwFupll5eSU9Z3Fi5w2qdLwg0
 2Rw=; b=B0UQMeN5zQWvE4tUoQWX3+c+sDx9NANsGpCjOmFvNnS1o0+eNsA8WJLI
 21NhcOB8tz6c6Twli17mBIVLJfv7ultssZijZ8pITSEC437g+7wyw/085wSnD7Zv
 T97OXbhtfs7dRa2LsN0wcjt94zv55DuzS3vRO+L5k2n2GvFe751bjAlaGI1Khi2o
 hCGoyGTnWrBzTqpnaNpp767PYo6DSRRheTX7TlIct/KhwiQ2h6PAWtOlXjX76qh3
 TNnxx2plOFm4apTRzMxvjAHDPvArfUW1V4PGbIuohlHxEh+HzlAhk0+cwU+/jouA
 SQA5ioLHZ5Ra6bfoTgdb4e/KFVOA2w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=hWlPxl
 AZhGz490QzwFupll5eSU9Z3Fi5w2qdLwg02Rw=; b=cJjt0HYX0I66A1Uxvj+4+2
 7P8uEc8+SyWqPMsKEHeRAcHI7MXZoggtyIYQk586sq/eVP/RXQkfiJv8q9lx/wrn
 iImSYTzpahdIYPTW0JkjpmlYdpGGqucgnsds6ctgCiMI+M5+GwyRtYbnFaIwNUR6
 rU6hPTMH3hdy5eWHcs2fCYFehAqB3bsMBLIlyktPMICPeyP1DPj1cvjAJEKmJSfl
 7tpb5WVGzKE2i7VY558GDgCoN7K92slFR9INh0ObIs4YmmRnTP63qJ9/A7KnRcXu
 8cGYGg5S8MlvuO2AlivRUgSYxwly0z1J4fzeWwzgmyncjIdE+4QmxZlx37Hfjwcw
 ==
X-ME-Sender: <xms:jlDSXsMVtum7jpdcgnje0LMyCQtK9yYzLDnYAAYencr5IfatPBYMYw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrudeftddgheduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucenucfjughrpeffhffvuffkfhggtggujgesghdtre
 ertddtvdenucfhrhhomheprfgrthhrihgtkhcuufhtvghinhhhrghrughtuceophhssehp
 khhsrdhimheqnecuggftrfgrthhtvghrnhepheeghfdtfeeuffehkefgffduleffjedthf
 dvjeektdfhhedvlefgtefgvdettdfhnecukfhppeejjedrudeluddrgeehrddugeeknecu
 vehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:j1DSXi-Szov7w1R8GMw4dePo89YuPBsIJUvTYf_eOe53zhTXVuPvtw>
 <xmx:j1DSXjTQ_ppoTNNzWKVqUwOOh0f3EpfFCRyAdzNDucurJ74LtXh0GQ>
 <xmx:j1DSXkvKYDpKZKe62jtk2DVeyeJ1z6vqNuSeEyU3MXA3RwcE0C5TRA>
 <xmx:j1DSXr_uj3juLuATFiUFU1bYWugXU2r_B30JgNhQIN5jl40wzuzRBg>
Received: from vm-mail.pks.im (x4dbf2d94.dyn.telefonica.de [77.191.45.148])
 by mail.messagingengine.com (Postfix) with ESMTPA id B6398328005E
 for <grub-devel@gnu.org>; Sat, 30 May 2020 08:24:46 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id f571c327
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO) for <grub-devel@gnu.org>;
 Sat, 30 May 2020 12:24:44 +0000 (UTC)
Date: Sat, 30 May 2020 14:25:11 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Subject: [PATCH 2/4] luks2: strip dashes off of the UUID
Message-ID: <f61cd836d4264e6f4ecb23472ce3e36a4c798dbc.1590840835.git.ps@pks.im>
References: <cover.1590840835.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="YiEDa0DAkWCtVeE4"
Content-Disposition: inline
In-Reply-To: <cover.1590840835.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.25; envelope-from=ps@pks.im;
 helo=out1-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/30 08:24:37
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
X-List-Received-Date: Sat, 30 May 2020 12:24:48 -0000


--YiEDa0DAkWCtVeE4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

The UUID header for LUKS2 uses a format with dashes, same as for
LUKS(1). But while we strip these dashes for the latter, we don't for
the former. This isn't wrong per se, but it's definitely inconsistent
for users as they need to use the dashed format for LUKS2 and the
non-dashed format for LUKS when e.g. calling `cryptomount -u $UUID`.

Fix this inconsistency by stripping dashes off of the LUKS2 UUID.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index e3ff7c83d..c847b4ac4 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -346,6 +346,8 @@ luks2_scan (grub_disk_t disk, const char *check_uuid, i=
nt check_boot)
 {
   grub_cryptodisk_t cryptodisk;
   grub_luks2_header_t header;
+  char uuid[sizeof (header.uuid) + 1];
+  grub_size_t i, j;
=20
   if (check_boot)
     return NULL;
@@ -356,16 +358,21 @@ luks2_scan (grub_disk_t disk, const char *check_uuid,=
 int check_boot)
       return NULL;
     }
=20
-  if (check_uuid && grub_strcasecmp (check_uuid, header.uuid) !=3D 0)
+  for (i =3D 0, j =3D 0; i < sizeof (header.uuid); i++)
+    if (header.uuid[i] !=3D '-')
+      uuid[j++] =3D header.uuid[i];
+  uuid[j] =3D '\0';
+
+  if (check_uuid && grub_strcasecmp (check_uuid, uuid) !=3D 0)
     return NULL;
=20
   cryptodisk =3D grub_zalloc (sizeof (*cryptodisk));
   if (!cryptodisk)
     return NULL;
=20
-  COMPILE_TIME_ASSERT (sizeof (cryptodisk->uuid) >=3D sizeof (header.uuid)=
);
+  COMPILE_TIME_ASSERT (sizeof (cryptodisk->uuid) >=3D sizeof (uuid));
+  grub_memcpy (cryptodisk->uuid, uuid, sizeof (uuid));
=20
-  grub_memcpy (cryptodisk->uuid, header.uuid, sizeof (header.uuid));
   cryptodisk->modname =3D "luks2";
   return cryptodisk;
 }
--=20
2.26.2


--YiEDa0DAkWCtVeE4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl7SUKYACgkQVbJhu7ck
PpQxWA/7B7b2gDvqPYj359Y+QMz+B2EFx73dqw3Hq8BWE3NQsNjzL4OiAuI0hGfH
v7ZNjawwQJ7PXY5bKz1bBPoB4JpKSDBuC34vXSyu9wKd3+gIBwqDhIVQqGCNixYq
9z//IbBxYkq8zU8B+CSBvT4EUWRBZEbbRwOpdDXcKcpnuOKm4M4/nn/KJ28xIOP4
QgdkbwdHMXlZdpAUPZ/Quy5+Due0v2+cK7CH2Wa4jviAWx/c6UUeZWZ+aCiPjaiN
S2idRndJxB+/OGngQIrm8huQZ7/Wtxg4L5YFnFPBCPgYsD5vQRHl14hrhg446Iac
d/ZA6StOluQLPZo0pgLjJBfRrF6kDk23XOkWnx+a46RTqGLKnYRPvfJc2IY6/Oip
TPlRxwZWDA/YUHBo62pJ6WbiaqNBbq5qBakwSLm2Qd7/A72/0pd25q9iVozVX9Zr
bIQv0E/J0nCcjcJjSyWG0C79oEPZY6W5AMLQJbiHv0DuGxia/8BTIAyKumGOsJUe
JqmKlsvZJ2TBta4LeQUah3VQzZRfq1zvBtKlUh+5WdGjbMAanKS9Kf8BP7HTlVjx
9PM6gBy+sZtET0m/qq7vCQHwJhW74szBWMbWbJj/iIDzDrymTn6cihjJil08sCKy
NYuPpB8K6XnjsOkOEZZfkUcWGuiN2Qyu13GsR20LRLQ+Bci8+Qk=
=pVbd
-----END PGP SIGNATURE-----

--YiEDa0DAkWCtVeE4--

