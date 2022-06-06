Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ny5Hd-000069-7P
	for mharc-grub-devel@gnu.org; Mon, 06 Jun 2022 01:28:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33836)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1ny5Hb-0008V6-GT
 for grub-devel@gnu.org; Mon, 06 Jun 2022 01:28:07 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:37309)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1ny5HZ-000227-Sb
 for grub-devel@gnu.org; Mon, 06 Jun 2022 01:28:07 -0400
Received: from compute5.internal (compute5.nyi.internal [10.202.2.45])
 by mailout.nyi.internal (Postfix) with ESMTP id 6B0225C00EC;
 Mon,  6 Jun 2022 01:28:05 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute5.internal (MEProxy); Mon, 06 Jun 2022 01:28:05 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
 :content-type:date:date:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:sender:subject
 :subject:to:to; s=fm2; t=1654493285; x=1654579685; bh=sSuDTPvjsJ
 pfhwtJwsG+aJewQ2GewN4ES6JlNG6zde4=; b=jZ4wT0Us/tIjFCGDbV0qFUuUtw
 sUVPviHgiBFRViHg5Ni7K+jhfAgSAXqjpCoLm1ivOFc5nYdKMb9CfT9D0Q2c6ODD
 2tqBGTjPjtMu7lCGhO1yN6yhZNshZC2Km4PuGMad9WOxAKsXT+1Ufv72HoKI7j7R
 Ltq6DwqrsdRJImeuES+8VGIbfo922//Uf2esHgHKdHyEBoUqbuou2NABRSlYIAR2
 kAHvIaNzZA4U+R8Td1Ak/AwpuXa1TITS3bwyX3VX2oYYeyA+SlxGmLwPNtBg9puN
 IUTxRFR1AiQYCqTXIfPD312ZjQzr2iTDjFxw4dvdmckw9zIktkI0K1VWHGRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
 :feedback-id:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:sender:subject:subject:to:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; t=1654493285; x=1654579685; bh=sSuDTPvjsJpfhwtJwsG+aJewQ2Ge
 wN4ES6JlNG6zde4=; b=pCkKCrkIEqUkkp8o7RqcYknoT42VwDmLwj6UldjyTSLw
 AWRSA0gmQW7yZP+BNHssvXno5x/ZrpOEZsjtf62zifOEomrEd5bkmiZ4CYMzEzWV
 eUxg/VwWWi8JW1FHVciXDyZcyFxN4Vq68G1WsGtJvb0zZoNBS9OuHlux36eczcuZ
 7h/VB0cFraI19inkj2GVr5fm2lJNOWPzqDW5DeM4p729i34jP7xXI3UmFtf2dkjz
 lBwMejToO9fRSGJl9tqeUL8eNQxYUcQvLHO2T3ZcDCgXnLlsro1B5b5MyCdtGEuK
 9rdjZzLKZAh4Up3Jtx+tKoc6/8tijUPI95b4Kd6mnQ==
X-ME-Sender: <xms:ZZCdYv2oQ-XEPL5EL9Rtl1y0nCh1MYlhmNsO7ixy-d7iZZDnvx7AiQ>
 <xme:ZZCdYuFd1N4yo-YH0-JGmoh5cecn43sIffedKyJOHw3eGIQeoAZ3rpsAEvEZuIqcT
 6ADJiZ-OKDDp03h1Q>
X-ME-Received: <xmr:ZZCdYv52kE2rVTbYdqT52EseWLK6FSi7VPACpfrHPU6Ue-4OabKFyQe_PzESxT27A5Lx-e6fjxFi3VQETL0N1fJq6_kgUJCV6LYw1iQ6PXLid8msObGryuo>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvfedruddtuddgleehucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvfevuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepueektdevtdffveeljeetgfehheeigeekleduvdeffeeghefgledttdehjeelffet
 necuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhsse
 hpkhhsrdhimh
X-ME-Proxy: <xmx:ZZCdYk1KdgzYLQQjVL4V4F0QDmOc36kt3viY206EZeZspqXFVEyrfA>
 <xmx:ZZCdYiGVXhYCewm83NhT6K77vVW4SkxAZg3gqjijTiTpBb8sw16DoA>
 <xmx:ZZCdYl_Bkxl3fwEoJbWsUvEq1fgrTeO0X5eLARcGJ1dERzo-MEF6qQ>
 <xmx:ZZCdYkNy3b74jzvB7B3L4_soBtH-i3QRh5sNtsd2K1FErthuFdKu7g>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 6 Jun 2022 01:28:04 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id f9ad2d98
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 6 Jun 2022 05:28:04 +0000 (UTC)
Date: Mon, 6 Jun 2022 07:29:00 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 2/2] luks2: Fix decoding of digests and salts with escaped
 chars
Message-ID: <84370adbaf018be5f3a0b34acef783f78e3500bb.1654493022.git.ps@pks.im>
References: <cover.1654493022.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ktyPNBsfhLIVEcQP"
Content-Disposition: inline
In-Reply-To: <cover.1654493022.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.25; envelope-from=ps@pks.im;
 helo=out1-smtp.messagingengine.com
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
X-List-Received-Date: Mon, 06 Jun 2022 05:28:07 -0000


--ktyPNBsfhLIVEcQP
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
index bf741d70f..728f93a8c 100644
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
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not unescape Base64 s=
tring");
+
+  successful =3D base64_decode (unescaped, (size_t)unescaped_len, (char *)=
decoded, decodedlen);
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


--ktyPNBsfhLIVEcQP
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmKdkJsACgkQVbJhu7ck
PpSxWw//Ty/vOIIdhFUhMVen3R41GfiJV1IhF6msJYlpQ/hLSQ04WEoo0W9klrnZ
ud+yO/5+kBobwFKmBl+lpNDZMLsK7ukoHucFrUPtdEZYaIM8fNrsyHJTl6uXKyCA
iDvuaH2bMAbjLY293uWhSOtcP7AcYyRpdhV4RhR7GQVKu3MuiCAWBAewegfVv7CY
QVbgWALXHr0m7Q8zbdyUuL4ESLLDH1ohYdsg8SoiGsiuhq17eRV4Rn1KjTDtq7OL
UdJ4VRzaPkrrX2u+0DCUPyJjAHCmLqxfTlJG9YtUreyKc2Z7qitaU4MZRCUL8isa
hsf9vpHfidPWsYnaCVtBc7S/ncBiwOGxKyBl9UnQjvt9D9cHnWZ1EE/0Vhf7FzEs
YZRf272tSocEDVgxAdq6cZJKlkZ86uYYT5t8Bzi55nkHGV1K5G89NaGZ76xGYH/k
y9ezZKFXiO8AvgWWPcQ/dn1kzRSBd+oyv3GWDRiGEmts8gzwtyLGOgw/il16deM6
Tyjvk0P4h+WBniXLcxXQNzIT7HABj+HvwX4iCSsZ/4uzJ/Pfx7YNryX5k0NFrLen
ag6SV4rXOe28Yb0G2uLlr4fXEG+mPIucyJvi2erXue5ntvLj1y08J236oAayOL0U
LDk9VtIdG611IMWrfxP3UbbyTCJ0fU9oDYKVXlNKL9m/1wPilCc=
=FQdH
-----END PGP SIGNATURE-----

--ktyPNBsfhLIVEcQP--

