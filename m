Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kFJ49-0004SL-1e
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2020 11:28:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60250)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kFJ45-0004P2-B9
 for grub-devel@gnu.org; Mon, 07 Sep 2020 11:28:17 -0400
Received: from wout2-smtp.messagingengine.com ([64.147.123.25]:40905)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kFJ41-0007Fi-3M
 for grub-devel@gnu.org; Mon, 07 Sep 2020 11:28:17 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id AB47A8F5;
 Mon,  7 Sep 2020 11:28:11 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Mon, 07 Sep 2020 11:28:11 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm2; bh=LaeuAW1OmuSYSX2Acu8/GaeA10p
 jUR+TsmGNnJ6Aljg=; b=N4bRXC/7bL5erxMJZv+pJR+EoJh7eEuIY6dAZThVXem
 HipF/zFbR1MyVB++cGZ7uALpGyXn9OPHZDT1pOq1XSCMMFQMU/UUaUS4YCXKxgfN
 6MBXKKsSIB0zpqErRsEAWFvK/zGw0OBpciOr0tDMnHv4AShyy4JkMZagHYymR7i8
 xKpn5W9U3vfDz2zqs8XRc0TolapOQ8T/vG5yjGan/aEH3XTNiZPBJ7Oq3W+deBJ1
 HU3gBgRLId4PRUnsN6+kIEP23EvKvcOz7U/XbCaa9fFnLKLk0ryxan4P5MBu648C
 R08Z9o40zC1okOx0JyrgrgB0jeuL2FtGFP361IUsdKQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=LaeuAW
 1OmuSYSX2Acu8/GaeA10pjUR+TsmGNnJ6Aljg=; b=UTcRs6wz3biskL9bkGD+mj
 fxc6kOB/t0EbkJ2MPkfh5Th7SbLegYKL9iIItoxpVKyicUxG6tAbUA/bHQtjb91s
 Q8viqbqL7S6CdH+RfAL1Z2uLeVVQ63xoajJNMNEsaXAlGT7/BZVpa5yg4QNFFjrS
 +WihWdeVVS9U5GSt6IjjzPab0S78KdIjG2LX28PyxBdZt22eLh89hlqWVLbcDk2m
 BZukOIX/Y0+QEMaGwTAEfX+oj8ttrCfNzWybhwxpJjCgZg2GtLIERyUTGXcGURgi
 b332j31Vg9902iqQosWq3FF1eU9dji/llu7tyQ0dbDP/dXXeFCBezfRlb7oOF3Cw
 ==
X-ME-Sender: <xms:i1FWX_RKxUCF-Oxg-B3545Tq6sgg0VlWWCT1plW3r4WlPLJ8o-Mrmw>
 <xme:i1FWXww-Ps6e1LrBKxvASOuJRHbKhiIOIQoarXSxDHzBN46FYc-gekOk1i6eJr-VG
 Bxabh9sB0KPvojHGw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedrudehtddgledtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepkeelrddugedrfeekrddufeegnecuvehluhhsthgvrhfuihiivgepleenucfrrg
 hrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:i1FWX02Lr06xuXB9-UV-UwmNWSkBevQBt3ok5n6uMecBXyfTrdXQRQ>
 <xmx:i1FWX_DpxK1EJDkrPnKR_bEm4O8Lfw-8drnwVlQY8nVMh2SNdqywHQ>
 <xmx:i1FWX4j_iOxfHCWsq3uoU9vEA-tVQ9lxDnOLuamzqVAamf_CgWZ0TQ>
 <xmx:i1FWX0ZDta4hxAJ46kcPNBwdd9ol1ObwLXfpI1CaO2Vw2-VMIcDqPQ>
Received: from vm-mail.pks.im (x590e2686.dyn.telefonica.de [89.14.38.134])
 by mail.messagingengine.com (Postfix) with ESMTPA id 889C23280063;
 Mon,  7 Sep 2020 11:28:10 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id fc30e861
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 7 Sep 2020 15:28:10 +0000 (UTC)
Date: Mon, 7 Sep 2020 17:28:08 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Denis GNUtoo Carikli <GNUtoo@cyberdimension.org>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 9/9] cryptodisk: Properly handle non-512 byte sized sectors
Message-ID: <81b8a7f915ff1a4499bd9c2e2ca92828a887d046.1599492346.git.ps@pks.im>
References: <cover.1598179677.git.ps@pks.im> <cover.1599492346.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="17pEHd4RhPHOinZp"
Content-Disposition: inline
In-Reply-To: <cover.1599492346.git.ps@pks.im>
Received-SPF: pass client-ip=64.147.123.25; envelope-from=ps@pks.im;
 helo=wout2-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/07 11:26:12
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Mon, 07 Sep 2020 15:28:17 -0000


--17pEHd4RhPHOinZp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Glenn Washburn <development@efficientek.com>

By default, dm-crypt internally uses an IV that corresponds to 512-byte
sectors, even when a larger sector size is specified. What this means is
that when using a larger sector size, the IV is incremented every sector.
However, the amount the IV is incremented is the number of 512 byte blocks
in a sector (ie 8 for 4K sectors). Confusingly the IV does not corespond to
the number of, for example, 4K sectors. So each cipher block in the fifth
4K sector will be encrypted with an IV equal to 32, as opposed to 32-39 for
each sequential 512 byte block or an IV of 4 for each cipher block in the
sector.

There are some encryption utilities which do it the intuitive way and have
the IV equal to the sector number regardless of sector size (ie. the fifth
sector would have an IV of 4 for each cipher block). And this is supported
by dm-crypt with the iv_large_sectors option and also cryptsetup as of 2.3.3
with the --iv-large-sectors, though not with LUKS headers (only with --type
plain). However, support for this has not been included as grub does not
support plain devices right now.

One gotcha here is that the encrypted split keys are encrypted with a hard-
coded 512-byte sector size. So even if your data is encrypted with 4K sector
sizes, the split key encrypted area must be decrypted with a block size of
512 (ie the IV increments every 512 bytes). This made these changes less
aestetically pleasing than desired.

Signed-off-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/cryptodisk.c | 44 ++++++++++++++++++++-----------------
 grub-core/disk/luks.c       |  5 +++--
 grub-core/disk/luks2.c      |  7 +++++-
 include/grub/cryptodisk.h   |  9 +++++++-
 4 files changed, 41 insertions(+), 24 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 0b63b7d96..6319f3164 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -224,7 +224,8 @@ lrw_xor (const struct lrw_sector *sec,
 static gcry_err_code_t
 grub_cryptodisk_endecrypt (struct grub_cryptodisk *dev,
 			   grub_uint8_t * data, grub_size_t len,
-			   grub_disk_addr_t sector, int do_encrypt)
+			   grub_disk_addr_t sector, grub_size_t log_sector_size,
+			   int do_encrypt)
 {
   grub_size_t i;
   gcry_err_code_t err;
@@ -237,12 +238,13 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *de=
v,
     return (do_encrypt ? grub_crypto_ecb_encrypt (dev->cipher, data, data,=
 len)
 	    : grub_crypto_ecb_decrypt (dev->cipher, data, data, len));
=20
-  for (i =3D 0; i < len; i +=3D (1U << dev->log_sector_size))
+  for (i =3D 0; i < len; i +=3D (1U << log_sector_size))
     {
       grub_size_t sz =3D ((dev->cipher->cipher->blocksize
 			 + sizeof (grub_uint32_t) - 1)
 			/ sizeof (grub_uint32_t));
       grub_uint32_t iv[(GRUB_CRYPTO_MAX_CIPHER_BLOCKSIZE + 3) / 4];
+      grub_uint64_t iv_calc =3D 0;
=20
       if (dev->rekey)
 	{
@@ -270,7 +272,7 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *dev,
 	    if (!ctx)
 	      return GPG_ERR_OUT_OF_MEMORY;
=20
-	    tmp =3D grub_cpu_to_le64 (sector << dev->log_sector_size);
+	    tmp =3D grub_cpu_to_le64 (sector << log_sector_size);
 	    dev->iv_hash->init (ctx);
 	    dev->iv_hash->write (ctx, dev->iv_prefix, dev->iv_prefix_len);
 	    dev->iv_hash->write (ctx, &tmp, sizeof (tmp));
@@ -281,14 +283,16 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *de=
v,
 	  }
 	  break;
 	case GRUB_CRYPTODISK_MODE_IV_PLAIN64:
-	  iv[1] =3D grub_cpu_to_le32 (sector >> 32);
+	  iv_calc =3D sector << (log_sector_size - GRUB_CRYPTODISK_IV_LOG_SIZE);
+	  iv[1] =3D grub_cpu_to_le32 (iv_calc >> 32);
 	  /* FALLTHROUGH */
 	case GRUB_CRYPTODISK_MODE_IV_PLAIN:
-	  iv[0] =3D grub_cpu_to_le32 (sector & 0xFFFFFFFF);
+	  iv_calc =3D sector << (log_sector_size - GRUB_CRYPTODISK_IV_LOG_SIZE);
+	  iv[0] =3D grub_cpu_to_le32 (iv_calc & 0xFFFFFFFF);
 	  break;
 	case GRUB_CRYPTODISK_MODE_IV_BYTECOUNT64:
-	  iv[1] =3D grub_cpu_to_le32 (sector >> (32 - dev->log_sector_size));
-	  iv[0] =3D grub_cpu_to_le32 ((sector << dev->log_sector_size)
+	  iv[1] =3D grub_cpu_to_le32 (sector >> (32 - log_sector_size));
+	  iv[0] =3D grub_cpu_to_le32 ((sector << log_sector_size)
 				    & 0xFFFFFFFF);
 	  break;
 	case GRUB_CRYPTODISK_MODE_IV_BENBI:
@@ -311,10 +315,10 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *de=
v,
 	case GRUB_CRYPTODISK_MODE_CBC:
 	  if (do_encrypt)
 	    err =3D grub_crypto_cbc_encrypt (dev->cipher, data + i, data + i,
-					   (1U << dev->log_sector_size), iv);
+					   (1U << log_sector_size), iv);
 	  else
 	    err =3D grub_crypto_cbc_decrypt (dev->cipher, data + i, data + i,
-					   (1U << dev->log_sector_size), iv);
+					   (1U << log_sector_size), iv);
 	  if (err)
 	    return err;
 	  break;
@@ -322,10 +326,10 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *de=
v,
 	case GRUB_CRYPTODISK_MODE_PCBC:
 	  if (do_encrypt)
 	    err =3D grub_crypto_pcbc_encrypt (dev->cipher, data + i, data + i,
-					    (1U << dev->log_sector_size), iv);
+					    (1U << log_sector_size), iv);
 	  else
 	    err =3D grub_crypto_pcbc_decrypt (dev->cipher, data + i, data + i,
-					    (1U << dev->log_sector_size), iv);
+					    (1U << log_sector_size), iv);
 	  if (err)
 	    return err;
 	  break;
@@ -337,7 +341,7 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *dev,
 	    if (err)
 	      return err;
 	   =20
-	    for (j =3D 0; j < (1U << dev->log_sector_size);
+	    for (j =3D 0; j < (1U << log_sector_size);
 		 j +=3D dev->cipher->cipher->blocksize)
 	      {
 		grub_crypto_xor (data + i + j, data + i + j, iv,
@@ -368,11 +372,11 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *de=
v,
 	    if (do_encrypt)
 	      err =3D grub_crypto_ecb_encrypt (dev->cipher, data + i,=20
 					     data + i,
-					     (1U << dev->log_sector_size));
+					     (1U << log_sector_size));
 	    else
 	      err =3D grub_crypto_ecb_decrypt (dev->cipher, data + i,=20
 					     data + i,
-					     (1U << dev->log_sector_size));
+					     (1U << log_sector_size));
 	    if (err)
 	      return err;
 	    lrw_xor (&sec, dev, data + i);
@@ -381,10 +385,10 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *de=
v,
 	case GRUB_CRYPTODISK_MODE_ECB:
 	  if (do_encrypt)
 	    err =3D grub_crypto_ecb_encrypt (dev->cipher, data + i, data + i,
-					   (1U << dev->log_sector_size));
+					   (1U << log_sector_size));
 	  else
 	    err =3D grub_crypto_ecb_decrypt (dev->cipher, data + i, data + i,
-					   (1U << dev->log_sector_size));
+					   (1U << log_sector_size));
 	  if (err)
 	    return err;
 	  break;
@@ -399,9 +403,9 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *dev,
 gcry_err_code_t
 grub_cryptodisk_decrypt (struct grub_cryptodisk *dev,
 			 grub_uint8_t * data, grub_size_t len,
-			 grub_disk_addr_t sector)
+			 grub_disk_addr_t sector, grub_size_t log_sector_size)
 {
-  return grub_cryptodisk_endecrypt (dev, data, len, sector, 0);
+  return grub_cryptodisk_endecrypt (dev, data, len, sector, log_sector_siz=
e, 0);
 }
=20
 grub_err_t
@@ -766,7 +770,7 @@ grub_cryptodisk_read (grub_disk_t disk, grub_disk_addr_=
t sector,
     }
   gcry_err =3D grub_cryptodisk_endecrypt (dev, (grub_uint8_t *) buf,
 					size << disk->log_sector_size,
-					sector, 0);
+					sector, dev->log_sector_size, 0);
   return grub_crypto_gcry_error (gcry_err);
 }
=20
@@ -807,7 +811,7 @@ grub_cryptodisk_write (grub_disk_t disk, grub_disk_addr=
_t sector,
=20
   gcry_err =3D grub_cryptodisk_endecrypt (dev, (grub_uint8_t *) tmp,
 					size << disk->log_sector_size,
-					sector, 1);
+					sector, disk->log_sector_size, 1);
   if (gcry_err)
     {
       grub_free (tmp);
diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
index 59702067a..2e1347b13 100644
--- a/grub-core/disk/luks.c
+++ b/grub-core/disk/luks.c
@@ -124,7 +124,7 @@ configure_ciphers (grub_disk_t disk, const char *check_=
uuid,
       return NULL;
   newdev->offset =3D grub_be_to_cpu32 (header.payloadOffset);
   newdev->source_disk =3D NULL;
-  newdev->log_sector_size =3D 9;
+  newdev->log_sector_size =3D LUKS_LOG_SECTOR_SIZE;
   newdev->total_length =3D grub_disk_get_size (disk) - newdev->offset;
   grub_memcpy (newdev->uuid, uuid, sizeof (uuid));
   newdev->modname =3D "luks";
@@ -247,7 +247,8 @@ luks_recover_key (grub_disk_t source,
 	  return err;
 	}
=20
-      gcry_err =3D grub_cryptodisk_decrypt (dev, split_key, length, 0);
+      gcry_err =3D grub_cryptodisk_decrypt (dev, split_key, length, 0,
+					  LUKS_LOG_SECTOR_SIZE);
       if (gcry_err)
 	{
 	  grub_free (split_key);
diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 26e1126b1..eb64a0596 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -492,7 +492,12 @@ luks2_decrypt_key (grub_uint8_t *out_key,
       goto err;
     }
=20
-  gcry_ret =3D grub_cryptodisk_decrypt (crypt, split_key, k->area.size, 0);
+  /*
+   * The key slots area is always encrypted in 512-byte sectors,
+   * regardless of encrypted data sector size.
+   */
+  gcry_ret =3D grub_cryptodisk_decrypt (crypt, split_key, k->area.size, 0,
+				      LUKS_LOG_SECTOR_SIZE);
   if (gcry_ret)
     {
       ret =3D grub_crypto_gcry_error (gcry_ret);
diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
index e1b21e785..ecb37ba43 100644
--- a/include/grub/cryptodisk.h
+++ b/include/grub/cryptodisk.h
@@ -48,6 +48,13 @@ typedef enum
=20
 #define GRUB_CRYPTODISK_MAX_UUID_LENGTH 71
=20
+#define LUKS_LOG_SECTOR_SIZE 9
+
+/* For the purposes of IV incrementing the sector size is 512 bytes, unless
+ * otherwise specified.
+ */
+#define GRUB_CRYPTODISK_IV_LOG_SIZE 9
+
 #define GRUB_CRYPTODISK_GF_LOG_SIZE 7
 #define GRUB_CRYPTODISK_GF_SIZE (1U << GRUB_CRYPTODISK_GF_LOG_SIZE)
 #define GRUB_CRYPTODISK_GF_LOG_BYTES (GRUB_CRYPTODISK_GF_LOG_SIZE - 3)
@@ -139,7 +146,7 @@ grub_cryptodisk_setkey (grub_cryptodisk_t dev,
 gcry_err_code_t
 grub_cryptodisk_decrypt (struct grub_cryptodisk *dev,
 			 grub_uint8_t * data, grub_size_t len,
-			 grub_disk_addr_t sector);
+			 grub_disk_addr_t sector, grub_size_t log_sector_size);
 grub_err_t
 grub_cryptodisk_insert (grub_cryptodisk_t newdev, const char *name,
 			grub_disk_t source);
--=20
2.28.0


--17pEHd4RhPHOinZp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl9WUYcACgkQVbJhu7ck
PpSn5Q/+K7fbuF4wX+2pfP69BgDjvikHWcv3CykujW7gp9G5IsTCrRzmzkm2eUIx
meGU7jk3QKCthTxqVO9avwNr8OJvk8SZDpxihkAP9X+cGW1FsIyN6PBexzXWQWvN
PveWawzzfLYcF9gKRKDkrhUOXX0G7RIhBO9Q8PFGk4PpkVPlkKnp3/buCa8n/30K
w+RGFgEYYCUCUMasGUiGbj1KHdFj6NwnH2CeZ1WymKiaOZaefQ8oJUE6DPzPk4UF
13cL//rFt93Ydm1gHFEK/vlGJatkgWisngx6Egm9+SR0Y7DCHgfAnn3que99JXoc
5VPog7hUr4HubjtRODbhjjKaPuPtmSjtGj7Qk7G6pp98H2E9t9ePWmuveTsalMiP
xNgQV84txL3lqN7EbIOVZjtx1ElFYSVroBIfVknrDpiNELEsDSELQKXaXDjuWJt6
fK8gwDILFPBJcuQH9Ix4gZz5jrK7YSEWPhZY9YTD+2mPX2X7WL4OcH8gIoca6Rl2
QRvV35RE7lcZNSbfgUpUuHx72kqlu2DL4Y8dAW/Yw/Sx+r6JJB2VzKEp9SBVwZNl
dvYwus4mrXgGquf+TbnFNceaKIbAzkUmSfIORCkCIwz87CIgOPh7CX8wX9x+AE31
eSOhhdAvd5fitC2bDZpm55tvImqOO9XneHGr7I7VjOQ4ZJShdhc=
=5BjM
-----END PGP SIGNATURE-----

--17pEHd4RhPHOinZp--

