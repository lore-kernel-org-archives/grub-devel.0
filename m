Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oNcOh-0006lU-HL
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2022 11:52:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54652)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1oNcOe-0006fn-KD
 for grub-devel@gnu.org; Mon, 15 Aug 2022 11:52:56 -0400
Received: from wout2-smtp.messagingengine.com ([64.147.123.25]:52529)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1oNcOc-0001Aw-M4
 for grub-devel@gnu.org; Mon, 15 Aug 2022 11:52:56 -0400
Received: from compute5.internal (compute5.nyi.internal [10.202.2.45])
 by mailout.west.internal (Postfix) with ESMTP id 21F833200933;
 Mon, 15 Aug 2022 11:52:53 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute5.internal (MEProxy); Mon, 15 Aug 2022 11:52:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
 :content-type:date:date:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:sender:subject
 :subject:to:to; s=fm1; t=1660578772; x=1660665172; bh=lxK1uZzbRd
 1EsGM0ZKv0/7Bgy3uLA7MuXWmdBtvpl+A=; b=jBBWOFpnkTqYRHzuSMhItcr/Pb
 ZX0nkKV4Xch97Hep4gT7a9pdRDe8h5Oy+yMaUZs8dr+79ZJ8iVuX/Kx5iuQD/lsO
 QxeFSXHUVTydoGveWXJWWK3l+v26w/aEviJ8/5ezYnHSezBTIplE6ticLTicAYFX
 wMAZN+EzDGXPsh5dDOlvq1w5+N3P8sv5/rE44MYxbtaFprA26n9zXsc+BdqX/eR2
 HXgVdAqtgxiJ/zfG+a8mQJR0c0VFv8ZmHlHe4FqeozR2DTXpnEc9RCkPf9fLo4o6
 vTYGS7NGB7WXDirRFmKMuPO311jUPmZMeRxTgpnzzQpPbbgFD3isaY2+7xow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
 :feedback-id:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:sender:subject:subject:to:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1660578772; x=1660665172; bh=lxK1uZzbRd1EsGM0ZKv0/7Bgy3uL
 A7MuXWmdBtvpl+A=; b=m9r/ZEzk8/1i5yjxVaPw8vxRm1/HWeC/5jhqvSFz3vjz
 BytYNf9+tV+Iw29XgzGKvMtJqBFWTMPNr93ZMvO2NG1wkWjOd1iBu/nWzVDXfRaw
 p4xWwPRYVvf+WIoslx0fiwL4IiFPwcIbBROtlbN3G7a4W35+T7YMfotp/75HjKHy
 Nu5nN1G0uxSfB8iddg1WamozCDrV2n33AOYoys+K/bNpEayMRrYdYgxhiTlwzKLm
 GJndZferajZglwJkDSjojJKDkXwPcbrKBNcMZQuOByJKImOATojpQyOQEBNb7Ueb
 9ZvuqRCpKQWOk2BMMMZeB5a86YwGJut86pBEKUl7xw==
X-ME-Sender: <xms:1Gv6Ykhl8atLmEdeJacxAZqITJguxxM-ZJxGSBj-4klY8oW2CzI7hg>
 <xme:1Gv6YtDrHC2t01D8oZzrvNjd60OXhRlpIQ0b3dalyHcqkBcQ1pma91uMj2tHabVX6
 x5KODlpXSecU0DlHg>
X-ME-Received: <xmr:1Gv6YsGfTezfT6NUxoxoY9Tr_otlrdO0mQwal0whjShLrns1uCAk278PRm9jWDgoPh3qnJkKJVZi6Bk3XPVwve_Rcy0xrLqacz_F1hRS2dKB7QLq7IJZcJk>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvfedrvdehvddgleeiucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvfevuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepueektdevtdffveeljeetgfehheeigeekleduvdeffeeghefgledttdehjeelffet
 necuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhsse
 hpkhhsrdhimh
X-ME-Proxy: <xmx:1Gv6YlTXY0Oxs1-7aiCf5u5-2OHGGyFEsVsyEULJiKRYNtlZRU4hSA>
 <xmx:1Gv6Yhzrq_p-7x0B44R7bi36VD8qFO3hcIKgux0d2RmuzXe4IlUsEw>
 <xmx:1Gv6Yj7fJLewdgWPaUXuZdiSgAAgsI5OPi8AZ9KGYKLRGidjY3xWvw>
 <xmx:1Gv6Ys-_BjOpvP9sPPht92tuEQeFIkFj4gKugXNY65LLTQIDoW31dA>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 15 Aug 2022 11:52:51 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id ef6a3e05
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 15 Aug 2022 15:52:50 +0000 (UTC)
Date: Mon, 15 Aug 2022 17:53:06 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v6 2/2] luks2: Fix decoding of digests and salts with escaped
 chars
Message-ID: <16ae4ef05c8046ab932f5d4710abfd781e867144.1660578567.git.ps@pks.im>
References: <cover.1660578567.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="z4GlmoheKYv501P4"
Content-Disposition: inline
In-Reply-To: <cover.1660578567.git.ps@pks.im>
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
X-List-Received-Date: Mon, 15 Aug 2022 15:52:57 -0000


--z4GlmoheKYv501P4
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
Reviewed-by: Daniel Kiper <dkiper@net-space.pl>
Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index bf741d70f..32cc8c6cb 100644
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
+  successful =3D base64_decode (unescaped, unescaped_len, (char *) decoded=
, decodedlen);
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
2.37.1


--z4GlmoheKYv501P4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmL6a+EACgkQVbJhu7ck
PpQ5kg/+IPdUF5Ln5NQSlXwcxN2fJ9IMTxsE9/aSwcn1rJlWt7MwGrzNxwM99mkL
xVt6TNR3cpIUWwuh9KWTk4Yw1//WhGnMKcjDmpoO5Qzj/UykZobtynOx42oxUMmR
u9Pxm5ARKXwzYvfjQy3C1DlacbIIEQe2Ke4e2la606gFNzyplRGtMsVFsMRRaD3K
uJMj2zGEl1x+om7Fy4pFHKsMbKCEFi6m6St+IqtsdoKR2c0TFmfHtRxff8/lZ69Q
DzxjR4zi/Ms4zh0kL0mR8K17QhkTL7n8NbmDX0xhCBXqazbIXXLJorTcW2r401rX
ripm8kqSX3fUc0rZGzEWQSFr64JkGC0q3kt++Ic26TeYNuIk5fmR7Rl962RDvJIp
4/kfVEy+XYgbuJtWnA2cSWGTbz1U2tb59kTimd4IxMrfj0wN4UUGajAZBNatXWWD
dkHyYr0XPonYl8HusbiaAYd+Ayu/3Qy7WntAZ5ivCwq+dvshwRJHxZwKOppxErzw
wr1TH0GeV2m6m35mUGEAlx3sWLwhH+bj+NI+v5mpiE8NY+2b+ozb+/t9G97mpBl1
CamWyPDpkIRnzJdVxvN4iGeFtWkQTkIk0Gf7vaVSBCIz40WXwQcaCDMv+4nrbR2X
gWAVAghvcJuJpZHsOk8+EgsxwRO4snE3I212lE2cN49g8GSTHeI=
=8e/a
-----END PGP SIGNATURE-----

--z4GlmoheKYv501P4--

