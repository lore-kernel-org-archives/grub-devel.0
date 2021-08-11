Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mDtOC-0004Q3-HG
	for mharc-grub-devel@gnu.org; Wed, 11 Aug 2021 14:55:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45864)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mDtOB-0004Pu-6h
 for grub-devel@gnu.org; Wed, 11 Aug 2021 14:55:43 -0400
Received: from out5-smtp.messagingengine.com ([66.111.4.29]:50559)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mDtO9-0000St-1U
 for grub-devel@gnu.org; Wed, 11 Aug 2021 14:55:42 -0400
Received: from compute2.internal (compute2.nyi.internal [10.202.2.42])
 by mailout.nyi.internal (Postfix) with ESMTP id 160605C00E4
 for <grub-devel@gnu.org>; Wed, 11 Aug 2021 14:55:38 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute2.internal (MEProxy); Wed, 11 Aug 2021 14:55:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:subject:message-id:mime-version:content-type; s=fm1;
 bh=cLQb/O/IaO9zaH4/FVEttJCWuPBVIYMb9kvBMhMP0mw=; b=EZure3gUy8ws
 62+5YfKEezd2OkIX5JPmR57GGAWfRLA5jPNAN2K+P+eTVoYKcPh3DqUEnXeT6K9n
 qQ98Ww1X6vhOXJ/4tZ6QrmPTMM9pZy9J1ihbxGKV64wzg3l33P43BYjt/WFShogv
 XjWkReDON+o9+7YNnJB5w7mJ3sfkNA8U+zDf73d/vGvHLP+stWK0uXIRn/80c6y5
 lRAp3oYFWZ2G1Y0vPgsMSG78I/mPp8JrAGdjO597OKbLqJg/mODlrj6xZQw+q5A7
 Hiw1dgQo6DdOMLNr/xo0LWqDAucCfTGKdR4R+AX+ufURsyKCXzMacDaLS+KU5bFB
 5APtedfCww==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:message-id
 :mime-version:subject:to:x-me-proxy:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm3; bh=cLQb/O/IaO9zaH4/FVEttJCWuPBVI
 YMb9kvBMhMP0mw=; b=swMmsucVNDm/n7azwYLB5BCsIfE1SuQ/h2P/WKJoiJ1qu
 +CbIPvYOujYdE25SRNQy5jQN7pxxEnpBRTOQdV0CaUbULh+/52GcF9XBrnh5m2cr
 ukLoR0gxJiuvOqD24+FPyD1Qsj0CkkPHmiJZlct5UXweyXKNCpdsUOsuJWWL3cU7
 QyZnHnZMGgRqmYNPA+tNXkIZvCwq0pTphk/OxxJp6DZuagrTSQhJSkLJG/A8TGEq
 m5njcsKcThy1tc/LpEnSCfBzyVU5sbiObkBg6PEoW7AdbrYyuuWAemwwW1OraLLO
 FqOUoGK71eq/ZZPYW26Y37buj0MjZ9HwvzLiYg+Lg==
X-ME-Sender: <xms:KR0UYTBbrTZY_1ZitkjrrpB-R7CgA54gUR0pAnXQtaWfqX9fYlDzfQ>
 <xme:KR0UYZgP8_8D3mwnV5xdzXlXwQmJefZcGI2r_MiYbM62BCLTtGBANfIWSujs8Na2l
 zBdryGh0x833BOLyw>
X-ME-Received: <xmr:KR0UYemLAIIz8Znw0Kb9MDZiq3QKrXigdPtZ0X-7j4dmcFJXpcGCy0LYSHSpXFh4u_nnWVSn7UII63dRnwcn4mlnJQUw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrkedugddufedtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucenucfjughrpeffhffvuffkgggtugesghdtreertd
 dtvdenucfhrhhomheprfgrthhrihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhs
 rdhimheqnecuggftrfgrthhtvghrnhepjeeifedvueelfffgjeduffdvgefhiefgjefgvd
 dvfeduvefffeevfffhgfekieffnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghm
 pehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:KR0UYVxUniVcJaHSFGNuePEKQx5p5NmLZcUQJ4qi4Z_kw3Uv5h4rwA>
 <xmx:KR0UYYRXSA0x063KTEy4AapJ72ExFxq3lSKKqQofHGiM5Ejv9zCpaw>
 <xmx:KR0UYYZ3BE3yuNwtw3AOcIi3Z_TspuQt6_RNtq-HL1Do51PO6Nzt8Q>
 <xmx:Kh0UYXOdwA2_z2TIQwgn5jtPWAvP-V5q5SyrLhy_KmTBAo-iFTw_sQ>
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <grub-devel@gnu.org>; Wed, 11 Aug 2021 14:55:37 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 44b46871
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO) for <grub-devel@gnu.org>;
 Wed, 11 Aug 2021 18:55:33 +0000 (UTC)
Date: Wed, 11 Aug 2021 20:55:32 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Subject: [PATCH] luks2: Fix decoding of digests and salts with escaped chars
Message-ID: <b3e53ade997e56fb7d611816d9d93bc0788d1e22.1628708038.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="a7gElDKUaYHcw90W"
Content-Disposition: inline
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
X-List-Received-Date: Wed, 11 Aug 2021 18:55:43 -0000


--a7gElDKUaYHcw90W
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

It was reported in the #grub IRC channel that decryption of LUKS2
partitions fails with errors about invalid digests and/or salts. In all
of these cases, what failed was decoding the Base64 representation of
these, where the encoded data contained invalid characters.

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

Signed-off-by: Patrick Steinhardt <ps@pks.im>
Reported-by: Afdal
---
 grub-core/disk/luks2.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 371a53b83..7e596f90d 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -383,6 +383,32 @@ luks2_scan (grub_disk_t disk, const char *check_uuid, =
int check_boot)
   return cryptodisk;
 }
=20
+static int luks2_base64_decode (const char *in, size_t inlen, char *decode=
d, size_t *decodedlen)
+{
+  char *unescaped =3D NULL;
+  size_t i, j;
+  int err;
+
+  unescaped =3D grub_malloc (inlen);
+  grub_memmove (unescaped, in, inlen);
+
+  /*
+   * JSON strings can escape some characters. Given that we expect
+   * Base64-encoded input here, the only character from the Base64 alphabet
+   * which may optionally be escaped is the forward slash. We thus strip a=
way
+   * the escape character if we see '\/' in the input.
+   */
+  for (i =3D j =3D 0; i < inlen; i++) {
+    if (i + 1 < inlen && unescaped[i] =3D=3D '\\' && unescaped[i + 1] =3D=
=3D '/')
+      continue;
+    unescaped[j++] =3D unescaped[i];
+  }
+
+  err =3D base64_decode (unescaped, j, decoded, decodedlen);
+  grub_free (unescaped);
+  return err;
+}
+
 static grub_err_t
 luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t *candidate_key,
 		  grub_size_t candidate_key_len)
@@ -394,9 +420,9 @@ luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t =
*candidate_key,
   gcry_err_code_t gcry_ret;
=20
   /* Decode both digest and salt */
-  if (!base64_decode (d->digest, grub_strlen (d->digest), (char *)digest, =
&digestlen))
+  if (!luks2_base64_decode (d->digest, grub_strlen (d->digest), (char *)di=
gest, &digestlen))
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid digest");
-  if (!base64_decode (d->salt, grub_strlen (d->salt), (char *)salt, &saltl=
en))
+  if (!luks2_base64_decode (d->salt, grub_strlen (d->salt), (char *)salt, =
&saltlen))
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid digest salt");
=20
   /* Configure the hash used for the digest. */
@@ -434,8 +460,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,
   gcry_err_code_t gcry_ret;
   grub_err_t ret;
=20
-  if (!base64_decode (k->kdf.salt, grub_strlen (k->kdf.salt),
-		     (char *)salt, &saltlen))
+  if (!luks2_base64_decode (k->kdf.salt, grub_strlen (k->kdf.salt),
+			    (char *)salt, &saltlen))
     {
       ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid keyslot salt");
       goto err;
--=20
2.32.0


--a7gElDKUaYHcw90W
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEUHSMACgkQVbJhu7ck
PpSwpw//UFEp8RrQ7/diK2ogkEjUTRiUmtGnXL0FPWE8mmg2yvoQLlKt2UDDQk/F
/cLLBO4mFtDts4u9C+P6V3xYAa0sa2agbob59iQPwOETFZsw1ROw9QvuDt6DW2E+
ZSucXTynh8X81CEgmGyd3KgDJuT0TLE5/s45pCwOd6l+VmbJ+yvf8Oaych122dp9
PzyiXd8f3yLUmsxaO6COG2xuda5G0i/Bi3fDIGBWU2fp4MMuZXSlSUsOlNmtYN60
l+GcU/mLdoFd8QheLwymNqGXLgdDCAks7Y4d0GL3ab8ziwwY8Mkb7h2rd53JCOF1
mjhsrm7Xm8FBgYn7XIZtqSiT+WWEshPLdiformcAc/XAWMYng3yywG4mEAIVdrQ0
uVLx0LejgxpbooWTgppvan2SdJ8typgNeLB5of0993Y8dgEIcuij2nAw0AYmeIQb
Alg8JiAfCB0jSjcAy00mceVwOrGHfsKiuxtwCfK5E6CpFmtvtd9npKUXhPjqcPdS
j5gAKSjDXCXknFdaoC+L4jpzU0uzEQXuCe+7jypfinwOss7mqhpmo2tPNBDXCzzF
Vge3475itKllJNd5P5ytZwiuJIW6i3VFr0uMvIuKa4R4UPM0s/RbdlGMbmgtA0EQ
BOoVCTylxtrYq/6pdCTn4G/RJDAO6S8nffXp5auXQAnQlHN6uQo=
=hm8H
-----END PGP SIGNATURE-----

--a7gElDKUaYHcw90W--

