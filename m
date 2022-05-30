Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nvhob-0002Pu-1l
	for mharc-grub-devel@gnu.org; Mon, 30 May 2022 12:00:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37138)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1nvhoR-0002Lf-8C
 for grub-devel@gnu.org; Mon, 30 May 2022 12:00:12 -0400
Received: from out4-smtp.messagingengine.com ([66.111.4.28]:46351)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1nvhoN-00062S-O9
 for grub-devel@gnu.org; Mon, 30 May 2022 12:00:10 -0400
Received: from compute4.internal (compute4.nyi.internal [10.202.2.44])
 by mailout.nyi.internal (Postfix) with ESMTP id 021475C01DB;
 Mon, 30 May 2022 12:00:06 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute4.internal (MEProxy); Mon, 30 May 2022 12:00:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
 :content-type:date:date:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:sender:subject
 :subject:to:to; s=fm1; t=1653926405; x=1654012805; bh=hqt9OCGe7g
 dVaC/OWBQbtnEw2+Pn8hNFtWz44JBAxOI=; b=b6olPVuydrVyUuuVx0f3j95vKQ
 jFbkgr1V5i6i1wgC7wQOTif0FdBB1Ps7f/BrunB4Yn+0Prabk0aUQ6v7UliuY6N2
 TUdLzeOSWXfD4hSddLzhIDvvxTBEF+LTKIvIY5ym7CEzf7CoIjMovet4aH8cEWVA
 +OlU9+IxWvQpGCJ8EeIyL3ysQq3JKm8g+7BLsN77omObLHVCLR9FPSAZc7o2qlUw
 Wa2mo+ArZXyUlkn28XbHnXXejRst1ocC4CkX5/0bbMIx0jdtQi2EnIEGdzuMRXhS
 cX+0qLYRgDf7yI+rAF1/2153ecrnK+Mn30NvnOtXb/jOAFg1X1+4lzGvNTXg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
 :feedback-id:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:sender:subject:subject:to:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1653926405; x=1654012805; bh=hqt9OCGe7gdVaC/OWBQbtnEw2+Pn
 8hNFtWz44JBAxOI=; b=D1qQlOtSpOyOBBvYsQYK53yZbEylyutBfLrPfIpxRydW
 th9XFhrPmcqmcu1K5ZxyU+FqkF3oVENunq9zGsT9EksPUIeeKLBrkAJwMXbxxWmM
 tO7j9HbxgghzVAHhDnO/GQ1Yy5eDS9Y+Z3q2806wpAkz6AIP+lTOSyNNUrucYbAM
 jR+0DLTkSpKMT3DDw/xKSTFiGxKV93MnIMEVG9x7HYTFCVfQduy2n5dWgutU2pIj
 b3yZ1tQ3nj0TedU35JfE4h2+/3suksQyAB9/qs7fUbnAIaRTRrQLkpXF6xA//vSa
 OeNqw3Dpn8yHRrJb+e0q67olV2RsmQRwhXIiS86ZaQ==
X-ME-Sender: <xms:BeqUYmnGs5iKjFdRrcGIdJ1VFdhevahyjavxysHxOFr9PZRIQUSgxw>
 <xme:BeqUYt3sj8dNuuJXKGbcZFAEcZSymHaWFddQWiNfqpjk2fYgt7I4kbf9-8I4zqm50
 Sj4hoIiF5tQ3JFTDg>
X-ME-Received: <xmr:BeqUYkrAMkAPamv2wCvj0StPscor3tCJCoYKz7nrSy_3jDGCaRxM6xRkosK8tiu1uZeOdwGsdxbyCHkz1A_FvDZbYllX2oLQAneoh6qmEps8Ebuydo6IlQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvfedrkeeigdelvdcutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvvefukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeeukedtvedtffevleejtefgheehieegkeeluddvfeefgeehgfeltddtheejleffteen
 ucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhlfhhrohhmpehpshesph
 hkshdrihhm
X-ME-Proxy: <xmx:BeqUYqnHeaPPBfkUGPoGUZCwahI-dztbzB0Lkdoo3NoZytQF8IWb1A>
 <xmx:BeqUYk2dS96et08b_EE-1fL4BZDTk5ZW0g3ybaPbnq3dq4rAsyC-oQ>
 <xmx:BeqUYhvEZ98_TlywiwhZ7RyGEQvCfz6LPXOIBjbxFDHdeK5sd0TLLg>
 <xmx:BeqUYh-_eKM7SE5Lc9T02HAiDaco30ZCvgGgIEfdm0BBf1UvynA5Cw>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 May 2022 12:00:04 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id fc498a49
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 30 May 2022 16:00:04 +0000 (UTC)
Date: Mon, 30 May 2022 18:01:05 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 2/2] luks2: Fix decoding of digests and salts with escaped
 chars
Message-ID: <69424b2d168490f425e1931b81a73c6149110372.1653926123.git.ps@pks.im>
References: <cover.1653926123.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="0FkdU7qAk9lIYxls"
Content-Disposition: inline
In-Reply-To: <cover.1653926123.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.28; envelope-from=ps@pks.im;
 helo=out4-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 30 May 2022 16:00:13 -0000


--0FkdU7qAk9lIYxls
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

It was reported in the #grub IRC channel on Libera that decryption of
LUKS2 partitions fails with errors about invalid digests and/or salts.
In all of these cases, what failed was decoding the Base64
representation of these, where the encoded data contained invalid
characters.

As it turns out, the root cause is that json-c, which is used by
cryptsetup to read and write the JSON header, will escape some
characters by prepending a backslash when writing JSON strings by
default. Most importantly, json-c also escapes the forward slash, which
is part of the Base64 alphabet. Because GRUB doesn't know to unescape
such characters, decoding this string will rightfully fail.

Interestingly, this issue has until now only been reported by users of
Ubuntu 18.04. And a bit of digging in fact reveals that cryptsetup has
changed the logic in a054206d (Suppress useless slash escaping in json
lib, 2018-04-20), which has been released with cryptsetup v2.0.3. Ubuntu
18.04 is still shipping with cryptsetup v2.0.2 though, which explains
why this is not a more frequent issue.

Fix the issue by using our new `grub_json_unescape ()` helper function
that handles unescaping for us.

Reported-by: Afdal
Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index bf741d70f..623607794 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -384,6 +384,24 @@ luks2_scan (grub_disk_t disk, grub_cryptomount_args_t =
cargs)
   return cryptodisk;
 }
=20
+static grub_err_t
+luks2_base64_decode (const char *in, size_t inlen, grub_uint8_t *decoded, =
idx_t *decodedlen)
+{
+  size_t unescaped_len;
+  char *unescaped;
+  bool successful;
+
+  if (grub_json_unescape (&unescaped, &unescaped_len, in, inlen) !=3D GRUB=
_ERR_NONE)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not unescape Base64 s=
tring");
+
+  successful =3D base64_decode (unescaped, unescaped_len, (char *)decoded,=
 decodedlen);
+  grub_free (unescaped);
+  if (!successful)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not decode Base64 str=
ing");
+
+  return GRUB_ERR_NONE;
+}
+
 static grub_err_t
 luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t *candidate_key,
 		  grub_size_t candidate_key_len)
@@ -395,9 +413,11 @@ luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t=
 *candidate_key,
   gcry_err_code_t gcry_ret;
=20
   /* Decode both digest and salt */
-  if (!base64_decode (d->digest, grub_strlen (d->digest), (char *)digest, =
&digestlen))
+  if (luks2_base64_decode (d->digest, grub_strlen (d->digest),
+			   digest, &digestlen) !=3D GRUB_ERR_NONE)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid digest");
-  if (!base64_decode (d->salt, grub_strlen (d->salt), (char *)salt, &saltl=
en))
+  if (luks2_base64_decode (d->salt, grub_strlen (d->salt),
+			   salt, &saltlen) !=3D GRUB_ERR_NONE)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid digest salt");
=20
   /* Configure the hash used for the digest. */
@@ -435,8 +455,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,
   gcry_err_code_t gcry_ret;
   grub_err_t ret;
=20
-  if (!base64_decode (k->kdf.salt, grub_strlen (k->kdf.salt),
-		     (char *)salt, &saltlen))
+  if (luks2_base64_decode (k->kdf.salt, grub_strlen (k->kdf.salt),
+			   salt, &saltlen) !=3D GRUB_ERR_NONE)
     {
       ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid keyslot salt");
       goto err;
--=20
2.36.1


--0FkdU7qAk9lIYxls
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmKU6kAACgkQVbJhu7ck
PpQzEw/8DxxuTHJpmnd694cYCcS+oWFsGdmzwZf3+4YxxMZSZs9ZYog91PQR31Yh
2lURm+ppqJ8MkHzkfjPPshGNAZZhqcoqxBrMcjJh10sFgGbNIAz21mgiXBxJUlbh
Nz8F1d1iocqDKXtHZSVLvmJnqM2YovEW6gspiFFYkKWqU2BJQqIk8nudbCjarzhu
APHi/I1mjF4kVu285t5+E4GweKhL5Q9R2RzsesPdMGzbZnBODbWPOzSUdGxfmzq2
XcZlarKn5ddDAUowXIRDL+3VCBDpJlpL0FPO4RsEnIutf6oKud61Y15Hp7MFjbdq
iQZSDMQFzJ6USPMI4wtq6F9Upf6C+y1VmkPudo5ShYUS1jF1NWsvJdX12WGTe7CJ
yBW94Sfv4CMdwjCCJUDwerSGysPSvEDc/Sz9daxy/foJcOK3vZ11mb0eIFoXwyDh
y3PAlEOnJmNnlwFEKeK26QsQh8DCVSffZm9aT0JXu6cs24EbReIul1m/mdxESlDX
ryv9wuAcQqkWRpZ5QUr5HGOGu5/sGNKRPYFkG8+VsJV3C9Q0Mlsoh/Gg86ISVkaT
vZEJMTzs7pVyPIAts9MDlbmqu+1ltJlhc1cQ/LFVfckCSV2wMoE12AwHkWsFr60H
1epAwCOrq/lfkP+/82HgcdqSqqunjpnAOA6+olFJX9dD3+ViBM0=
=t4KN
-----END PGP SIGNATURE-----

--0FkdU7qAk9lIYxls--

