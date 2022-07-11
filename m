Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oAqtk-0003uh-DK
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2022 06:44:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51512)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1oAqtf-0003qx-4p
 for grub-devel@gnu.org; Mon, 11 Jul 2022 06:44:12 -0400
Received: from wout2-smtp.messagingengine.com ([64.147.123.25]:42655)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1oAqtd-0006oE-G5
 for grub-devel@gnu.org; Mon, 11 Jul 2022 06:44:10 -0400
Received: from compute2.internal (compute2.nyi.internal [10.202.2.46])
 by mailout.west.internal (Postfix) with ESMTP id 10A0B32001E9;
 Mon, 11 Jul 2022 06:44:07 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute2.internal (MEProxy); Mon, 11 Jul 2022 06:44:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
 :content-type:date:date:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:sender:subject
 :subject:to:to; s=fm3; t=1657536247; x=1657622647; bh=uqvXcIkNXp
 p0mOqBIeGdZgNxFWTCN/tKVD99m3lRFX4=; b=wHCVc/FwPjcTNT1PRLHANLqmKk
 Jq665j6KnK0oWTdTsvcx5o8bnL6UcWwx8rPMdiG9P8jeKfWPExIl0CRbKUQG9ywy
 gKmR5johUPFAB4y0cpvplwDTUzmtYxB+y5kKe7ROLuhwEXMwWLfKK3P83gcjmcpP
 yV1k4OSRwZbHlOcPTopMFidQxYhHYd5dn0P8Bw7LgFMzeNcCnsG7+awA0TqiE9Y0
 48+NV8CB2g9Uom2x3VaC8S8OLT4Firs7IeTNxSM7Bi1lKhdTdmv5Yaqxlek3P4cI
 7FSy4X4iWDPZ+wIY+iCc4ZMOQvsfp8kf38OGZZ/G5kuDLNTRiFY6kydnnbvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
 :feedback-id:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:sender:subject:subject:to:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm3; t=1657536247; x=1657622647; bh=uqvXcIkNXpp0mOqBIeGdZgNxFWTC
 N/tKVD99m3lRFX4=; b=ItP9paj5Z5BfDTilq3J2epIxpkP1bjs+n/q05XRwIz7l
 BFTqELA6kp1YoHoR5VV+RmZ9cnBrG6xupG5KMT7RBIoFptpNBexsnbm1h/xPrTPQ
 xnlpdinLfYpHiDNxIMJwpy1w9Ye+CchpDzaiRbr3J1Au0vPYsDLpwbFER3XO7OjH
 iKDruN9coq8ARsZCU7om4ApKL8Zb2n1fUbnTSIYrzjDdJ0Lni0HPbOLBjS+9SlgN
 fgtEtvf6NCezmOoCzb1E4vwyfyg5xSmuTRzgWAHdanruAWySaXFVeCsnjW4UrOP8
 mjF1T+mBmjPzsh0nBgsfiK1JWPDxacXCQY/jTx3wag==
X-ME-Sender: <xms:9v7LYsFzsB_jeHOVohG6Vl4HJUq-CEJKEEdibXvnEbYD6x1w3a4kTA>
 <xme:9v7LYlXLAmI9fFXAhGrLjYsujSY8WBwxxithJNghZIy_QgW6slA2wDyCqjcMUA0A7
 RtMYRprY009EX6uFg>
X-ME-Received: <xmr:9v7LYmJJm10HP8gYQtWI9WKzK78M9HSU7gu0Px3avuUkYekXxwdl8oAq2X9tLqRWR0nlG9ZNq_kjaHM0RO4Bd4SVYsFJ_BPCvEz6AdzokPTeKvImv1JCT-g>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvfedrudejfedgvdelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvfevuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepueektdevtdffveeljeetgfehheeigeekleduvdeffeeghefgledttdehjeelffet
 necuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhsse
 hpkhhsrdhimh
X-ME-Proxy: <xmx:9v7LYuG2R0ahRPBmTPMv7PzG6_SgxsvgvkBL8KI24-fCDx3S3ZdjBw>
 <xmx:9v7LYiXIhkxMU5KEgxIFb5p0IJxmaJj7dzDZINKaikYVP10C0HldxA>
 <xmx:9v7LYhMSN8YMFPPMXgeYnkNLThdHJ1e2ffECACaRnjoNeOHFnNo4VQ>
 <xmx:9_7LYlddsOLA_iFOD5B-iPpS8gJALefE05C3d3UGry0XF1j5jeVasg>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 11 Jul 2022 06:44:06 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id f13ec97f
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 11 Jul 2022 10:44:05 +0000 (UTC)
Date: Mon, 11 Jul 2022 12:44:59 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 2/2] luks2: Fix decoding of digests and salts with escaped
 chars
Message-ID: <60ccd669d4d7fc24b92e453a9a95f3fd915b1f8e.1657536104.git.ps@pks.im>
References: <cover.1657536104.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="vptRBK8OpY/lXvpr"
Content-Disposition: inline
In-Reply-To: <cover.1657536104.git.ps@pks.im>
Received-SPF: pass client-ip=64.147.123.25; envelope-from=ps@pks.im;
 helo=wout2-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 11 Jul 2022 10:44:12 -0000


--vptRBK8OpY/lXvpr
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
index bf741d70f..c24c6e98d 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -384,6 +384,24 @@ luks2_scan (grub_disk_t disk, grub_cryptomount_args_t =
cargs)
   return cryptodisk;
 }
=20
+static grub_err_t
+luks2_base64_decode (const char *in, grub_size_t inlen, grub_uint8_t *deco=
ded, idx_t *decodedlen)
+{
+  grub_size_t unescaped_len =3D 0;
+  char *unescaped =3D NULL;
+  bool successful;
+
+  if (grub_json_unescape (&unescaped, &unescaped_len, in, inlen) !=3D GRUB=
_ERR_NONE)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("could not unescape Base6=
4 string"));
+
+  successful =3D base64_decode (unescaped, (grub_size_t) unescaped_len, (c=
har *) decoded, decodedlen);
+  grub_free (unescaped);
+  if (!successful)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("could not decode Base64 =
string"));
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
2.37.0


--vptRBK8OpY/lXvpr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmLL/yoACgkQVbJhu7ck
PpQhbA//Z/s6ert05gu4WI9BFGqs/AP29LEE/7PGnKA5krSbTcr81S7qtudquxl4
9EJfEYZoKHpzbMJ+qD3c7EMxeymmYk/V58I1ouSEoIS4pw+PaFxgltld9chKtM/L
rhGo9yfMGLtdjhWoalRqqKnlYM8yeCiroj6LQE+W+4UZVHc2ThSjnxL2LirUOYTT
y4VWN5joV6XF2EZs+iddXRZqhoxuz4R4iiUKydCWAG3xb9uJBaS3V3SdU91txrwe
6lLI0XBGXWUcc7x/vi5QT9vIH9K/z1mUn2OpprvJaWQcYzAnZOuB9enx4oLJrHsg
v2fK9KBduprKc10JiD726N9+BHr8cz6zBnFPHNfhbIbDAk3IappC/3Yr1ueZm72e
5jg0YqL8TQyExemiYnd/OgSqxenc/9vzG+zMuFIfas9hvst5YWmmf0AJtUpjBJGl
Kd2nRkljEscJHzdCvmaOPVJyMkhO5zUJJb9UQhrCZGTEXSymPLd9b9MLLL4SnCCk
qSSmAcEQmd5jStbfaxV2A9xMDP1t929yPa8lHZobgRqKK2s9QLFB36/1/47GNc1H
s5bGeUeEF14MNHeu6D1JRMlIJescDEWsuayjUeZEDfigqz7R3dU7oY9HrTesgXQD
Ga2iKZUG8wGbk57miGb3LtTuq0sMOBKF5yHHClM/Ab+naCxoArI=
=8WtE
-----END PGP SIGNATURE-----

--vptRBK8OpY/lXvpr--

