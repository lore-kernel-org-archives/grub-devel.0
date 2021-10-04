Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mXM4g-0001yU-VY
	for mharc-grub-devel@gnu.org; Mon, 04 Oct 2021 07:24:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34226)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mXM4e-0001xI-Lj
 for grub-devel@gnu.org; Mon, 04 Oct 2021 07:24:00 -0400
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:60503)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mXM2h-00045t-Rj
 for grub-devel@gnu.org; Mon, 04 Oct 2021 07:24:00 -0400
Received: from compute6.internal (compute6.nyi.internal [10.202.2.46])
 by mailout.west.internal (Postfix) with ESMTP id 3F59032009F8;
 Mon,  4 Oct 2021 07:21:57 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute6.internal (MEProxy); Mon, 04 Oct 2021 07:21:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:mime-version:content-type; s=fm2;
 bh=Rt6qJ4qQodZFnLkq+f7t+kWV9TjdyMGm+/MM9282Cr8=; b=Y5yvJnVbEBMB
 PiPQDkJHAb2mgF9SFjBk40RgOvqc2oGLggw94dfT0uR86L5E+qS0OXiyCpJqRs8j
 7MYM2DHRkaWpUQ4QfGwZbvoSn3WPskQFTxld/ToDYgdQDDf+HgP12HCFrvKZ9Dih
 pk31XDAezunM9Tw7NWD3Q+ZgPMCWOFHJxYC/TVVdPtHQyxLibZrwpEIz6WflorRe
 VKHtlR0hUQSkGLrytzZisctK3BmmhdOYqpDmz5W01OqYLXmpULH47Vd7rPzUg5L/
 3l4ujlqOMGaTeCt1mG0P/D9AZ/YA/BDXQUz4QoV27a8+dqQW9x4619YRRkz+arNE
 whGUZToMFg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:message-id
 :mime-version:subject:to:x-me-proxy:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; bh=Rt6qJ4qQodZFnLkq+f7t+kWV9Tjdy
 MGm+/MM9282Cr8=; b=c2ySgEZQkgPDGVDdI8c/fsSaqUcP1ZJ/a7og1AzmyJTA+
 Sbw2xolTlknYbUoE+uckZXlEJziFONDeh85KQomnVADoRqO4AtrciVCSRUV4qXTo
 6o403AKQDQL2yUx9fTuTqpHfkLXm6Bv8CSMix9ksbsQXKP1HU5uuEBWGBnfEnvIb
 5uoe9H4bdUB9iF8TWZFBZUAsVUBYD4f5R8l5pHS4KI7kKwQbAjYgVdZQkI28ZZFd
 RLKrXILt8/Y/+3gTGreM8xBX4IMBdsCKEmu6wHzjAXhjVRsd9Q3kDIf5IXW3mRgj
 MpyJrmzcyaRwN5n6K8NGlrtKD5blCErALByzMQ1tg==
X-ME-Sender: <xms:1ONaYQZ2OHcGdkp2DjshTXdAFxGV33Y8poQ2BtBCFIElH-15oeo9fQ>
 <xme:1ONaYbbAkcZcl92yd1clTV0_X95LLE_zoS4WwTfIlDhezRfRxc2xT1IvQQk17mFCE
 aQwx16SfplIgSAXNQ>
X-ME-Received: <xmr:1ONaYa_pWvIIWMUcO6UWY5Nmdfb1WeIeKJzK4o8tf22SrvIk-cVVZrfBlT0xRc1ewWHwpsTUYgJcWf4SoSsmF71vKGOiqHzXixVGsrTc6LTn1ig6uigYOUB6>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrudelvddgfeejucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfggtggusehgtderredttddvnecuhfhrohhmpefrrghtrhhitghk
 ucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrhhnpe
 ekjeekveduveelgfffieelleevjeefjedtgeejvdeuvdeuhefgueduueeliefhtdenucff
 ohhmrghinhepihgvthhfrdhorhhgnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrg
 hmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:1ONaYaol4FIPRs744DirLQXsMWJzlhD07kdjnhKNWI3d0JfJ9l4VfQ>
 <xmx:1ONaYbqJQgw7QOe_KyGkC8gj-zRskSlrTKKSECGEQ7_GQeoObASPRg>
 <xmx:1ONaYYRccMRYHMTw_ll5ya9cNqYH1GMVuJBqdYQBQ5d26kp0-Y5KKQ>
 <xmx:1ONaYUB8MglSKQh4Dqne_vJBYxPuCgJX10qwpMLxM4jLMZo8oS0BTw>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 4 Oct 2021 07:21:55 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 5a3ecd2e
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 4 Oct 2021 11:21:53 +0000 (UTC)
Date: Mon, 4 Oct 2021 13:21:49 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH v2] luks2: Fix decoding of digests and salts with escaped chars
Message-ID: <9b54f2a80e02e5c40e22ab7293d06c4d49945bc2.1633346367.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="tJSTC185XxgT5OWi"
Content-Disposition: inline
Received-SPF: pass client-ip=64.147.123.24; envelope-from=ps@pks.im;
 helo=wout1-smtp.messagingengine.com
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
X-List-Received-Date: Mon, 04 Oct 2021 11:24:01 -0000


--tJSTC185XxgT5OWi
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
characters by prepending a backslash when writing JSON strings. Most
importantly, this also includes the forward slash, which is part of the
Base64 alphabet and which may optionally be escaped. Because GRUB
doesn't know to unescape such characters, decoding this string will
rightfully fail.

Fix the issue by stripping the escape character for forward slashes.
There is no need to do so for any other escaped character given that
valid Base64 does not contain anything else.

Reported-by: Afdal
Signed-off-by: Patrick Steinhardt <ps@pks.im>
---

Changes compared to v1:

    - `luks2_base64_decode` now takes `decoded` as `grub_uint8_t *`
      instead of as `char *`

    - Adapted the comment explaining why we only unescape forward
      slashes, based on Glenn's feedback.

    - Fixed error handling for the new function. `base64_decode` returns
      a bool, where `true` indicates success. In v1, error handling only
      worked by chance due to accidental double negation. We now
      properly handle errors returned by `base64_decode` and return
      `grub_err_t` errors.

Patrick

 grub-core/disk/luks2.c | 48 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 44 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 371a53b83..2a70c66dc 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -383,6 +383,44 @@ luks2_scan (grub_disk_t disk, const char *check_uuid, =
int check_boot)
   return cryptodisk;
 }
=20
+static grub_err_t
+luks2_base64_decode (const char *in, size_t inlen, grub_uint8_t *decoded, =
size_t *decodedlen)
+{
+  char *unescaped;
+  bool successful;
+  size_t i, j;
+
+  unescaped =3D grub_malloc (inlen);
+  if (!unescaped)
+    return GRUB_ERR_OUT_OF_MEMORY;
+
+  grub_memmove (unescaped, in, inlen);
+
+  /*
+   * Characters in JSON strings may be escaped, either via their six-chara=
cter
+   * "\uXXXX" representation or (at least for a subset of characters) via a
+   * single backslash. In context of the Base64-encoded string we expect h=
ere,
+   * the only character that gets escaped by cryptsetup is the forward sla=
sh.
+   * So while incomplete, we only strip away the escape character if we see
+   * '\/' in the input.
+   *
+   * See https://datatracker.ietf.org/doc/html/rfc8259#section-7 for more
+   * information on escaping in JSON.
+   */
+  for (i =3D j =3D 0; i < inlen; i++) {
+    if (i + 1 < inlen && unescaped[i] =3D=3D '\\' && unescaped[i + 1] =3D=
=3D '/')
+      continue;
+    unescaped[j++] =3D unescaped[i];
+  }
+
+  successful =3D base64_decode (unescaped, j, (char *)decoded, decodedlen);
+  grub_free (unescaped);
+  if (!successful)
+    return GRUB_ERR_BAD_ARGUMENT;
+
+  return GRUB_ERR_NONE;
+}
+
 static grub_err_t
 luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t *candidate_key,
 		  grub_size_t candidate_key_len)
@@ -394,9 +432,11 @@ luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t=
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
@@ -434,8 +474,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,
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
2.33.0


--tJSTC185XxgT5OWi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmFa48wACgkQVbJhu7ck
PpQ19Q//eTa9Y22po0Ar6b8s1S2ueke6xdORDLsJ6u9NiXh20LfKCsdWOEw4KEpM
NxHHw6dMhkdWoLB04CynNDyRfTFDlL+90rfiBm1B3K2VpqaJnZMKeoX3tOFbVsmO
F2iCBRWhH4mpfTwYod+rOgF/dZXze/0bIc6vIFHWk7OYalIl507ZA2Qr5+ZPF68J
eP3rwYy+9lg67lJFhoNwpLajow2ZjKo+jKkHeY1s3szPfnMF+Uhbsfu608IYL1T1
iojJY1EQlTy7DDBFvKdsdr0gQrgOo6b35UBt9pGBFH3lNTxTXJODZv+ylyQss0p7
n0iR2xL2C5HMICmCB6obdqdiMeh8suxg08tdW8vy/WkLqQfMW+/EY3116XKiO2+x
JqS3OFWanbRqViJBzz1evPysyC2i94RNuwSIwe1Dj8UDnmTUK1Ukvd9XGCj2xU1i
xsivNDsr9CB6+BEYL2pDxfWh4Bd60EquyCTC6V5RLy/wrNlqsU91fah4IKNuHluT
EaIBsjqD1I4R/zvfeUi7ZEuG5IwclwXBz4toClGLtqL3O9gK/3sdhlBmPNONX9mD
fx1P1+x74THQOPdNKFG4yptSzPaNuv+E2/KOHkRVM8Fms9ukVtbztzcnhz8xrUGH
L3GQMDK+vXQQJ7dor0pNayqpbwiA9kXcgufewr6377BXcL7wJiY=
=Mik2
-----END PGP SIGNATURE-----

--tJSTC185XxgT5OWi--

