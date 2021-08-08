Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mCjKr-0003dR-2u
	for mharc-grub-devel@gnu.org; Sun, 08 Aug 2021 09:59:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43442)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCjKk-0003Sx-7L
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:59:22 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:48755)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCjKQ-0004VP-D3
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:59:21 -0400
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id 77C1A5C012B;
 Sun,  8 Aug 2021 09:59:00 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Sun, 08 Aug 2021 09:59:00 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=W2NNr/HuwSSs7D0CdGgjtZ1F+Q6
 it8esibuubQZWtNU=; b=AaPVkV/nuL/2y+KPhoQ1yNOrnq25hKMp7+NE1E9/7aI
 oiz0rVzdGRhXevqEWxHPWBgeD5HAKXdZFKjEL4aFOErvowNhzurQkoIs6jQWg1Uv
 lgAriASpLY/7ijnc9jq+NtiiHkWtxyfL1ongaflgaSHfjzSDF5s2I4ZZfwMlv/a2
 FAQBPr1JBmjMqD6EtDFakvoDr00v+0Et4HqOjiopyRcFyd1IkBilTrDEBTABHxXD
 U1F2P/wD7/akvSAf7Qvhh4Z7DS/vsWCjNmlk+xQKD709VUQL5NaSi6l0qyvAe8Wx
 JzCqVIe9RcwzW4nKFzwHvpi7/PCGUG7Ez+MrajIIqdA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=W2NNr/
 HuwSSs7D0CdGgjtZ1F+Q6it8esibuubQZWtNU=; b=AGG9h5FHNVJAwZ+kM+F7tI
 lZiXN6S9Tt8GHeZbZ5YsRWxH7SikM0CWNd1KFj87dfPgfy0UIsMZW76yRzi+0XeB
 6SaNMa6fmkdNTBTYzp33XAcHcKtsi10K/Pllft/z/uIRvahLkyOVYwTPAdIVflUi
 qWbuvXtNZvPpYpki4wZki5L8O6pMDwN+Uu18dTlXKjdznpn2R47pIvK83rbr1Hm+
 gn/oOUtA42YNj+WsL6jnD14vl5rNQmuXv9xF92jaTmAeYBnilRw/e14NBrPpCJND
 zsjX633iHgMZ21Ms1YeyMQrpTVhVzsnkI4UcMTKTOQhU7iDgQN9ReXYdXOLtMmtw
 ==
X-ME-Sender: <xms:JOMPYdlR5M5feq2xpTJnI2MJbWWxsw-zKOpDiAk217wMNVKXEzTqMQ>
 <xme:JOMPYY3rwSK2WlYRTuzUa4GN-wk3jUrM8E0gETV2apIVd2mrmprALE9u-GQyn7fIS
 Mqf1VhCSBkHRYZ5bA>
X-ME-Received: <xmr:JOMPYTpRjmnQ_2IU8bemROp3vQIsjSHpWYLez6wgBwiGY0vyapTpBBHAbjWWIFGvxiSI_Xdds963NVJEzQ1kOfsURz4c9oysiDsgylxRwhOnU3-iwxuZJQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrjeehgdejudcutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:JOMPYdkd7kBEauTppCZELbjzCeuUDBaDt9R2NycWOCFvjreEb40x9A>
 <xmx:JOMPYb1vg4K5M3NbAdP-_T8JBVtjZA0hXo0bnDJ3UspP9MpW75DJRg>
 <xmx:JOMPYcv9fBFZAb9ehg6aC5cpoPiNtEyrTytElc_2-BI6Ds3O5zTukQ>
 <xmx:JOMPYUL8u6_ryDxbwmhEFju5jQYvsZbIdUVcL2hPayXb14sul-x6HQ>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 8 Aug 2021 09:58:58 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 096126fb
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 8 Aug 2021 13:58:58 +0000 (UTC)
Date: Sun, 8 Aug 2021 15:58:56 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leif Lindholm <leif@nuviainc.com>,
 agraf@csgraf.de, pjones@redhat.com, mjg59@google.com,
 phcoder@gmail.com, Milan Broz <gmazyland@gmail.com>,
 petr.vorel@gmail.com, Dmitry <reagentoo@gmail.com>
Subject: [PATCH v4 4/5] luks2: Discern Argon2i and Argon2id
Message-ID: <e4063587851cad556a2845afaa14a31f1ffcb271.1628430731.git.ps@pks.im>
References: <eadc4bcd89070ec5468a9224bbf5fdb708d3d269.1583866610.git.ps@pks.im>
 <cover.1628430731.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="yE3KUpx2BukYrdOy"
Content-Disposition: inline
In-Reply-To: <cover.1628430731.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.25; envelope-from=ps@pks.im;
 helo=out1-smtp.messagingengine.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-List-Received-Date: Sun, 08 Aug 2021 13:59:23 -0000


--yE3KUpx2BukYrdOy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

While GRUB is already able to parse both Argon2i and Argon2id parameters
=66rom the LUKS2 header, it doesn't discern both types. This commit
introduces a new KDF type for Argon2id and sets up the parsed KDF's type
accordingly.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 371a53b83..02822c777 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -40,6 +40,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
 enum grub_luks2_kdf_type
 {
   LUKS2_KDF_TYPE_ARGON2I,
+  LUKS2_KDF_TYPE_ARGON2ID,
   LUKS2_KDF_TYPE_PBKDF2
 };
 typedef enum grub_luks2_kdf_type grub_luks2_kdf_type_t;
@@ -92,7 +93,7 @@ struct grub_luks2_keyslot
 	grub_int64_t time;
 	grub_int64_t memory;
 	grub_int64_t cpus;
-      } argon2i;
+      } argon2;
       struct
       {
 	const char   *hash;
@@ -162,10 +163,11 @@ luks2_parse_keyslot (grub_luks2_keyslot_t *out, const=
 grub_json_t *keyslot)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing or invalid KDF");
   else if (!grub_strcmp (type, "argon2i") || !grub_strcmp (type, "argon2id=
"))
     {
-      out->kdf.type =3D LUKS2_KDF_TYPE_ARGON2I;
-      if (grub_json_getint64 (&out->kdf.u.argon2i.time, &kdf, "time") ||
-	  grub_json_getint64 (&out->kdf.u.argon2i.memory, &kdf, "memory") ||
-	  grub_json_getint64 (&out->kdf.u.argon2i.cpus, &kdf, "cpus"))
+      out->kdf.type =3D !grub_strcmp (type, "argon2i")
+		      ? LUKS2_KDF_TYPE_ARGON2I : LUKS2_KDF_TYPE_ARGON2ID;
+      if (grub_json_getint64 (&out->kdf.u.argon2.time, &kdf, "time") ||
+	  grub_json_getint64 (&out->kdf.u.argon2.memory, &kdf, "memory") ||
+	  grub_json_getint64 (&out->kdf.u.argon2.cpus, &kdf, "cpus"))
 	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing Argon2i parameters");
     }
   else if (!grub_strcmp (type, "pbkdf2"))
@@ -445,6 +447,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
   switch (k->kdf.type)
     {
       case LUKS2_KDF_TYPE_ARGON2I:
+      case LUKS2_KDF_TYPE_ARGON2ID:
 	ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Argon2 not supported");
 	goto err;
       case LUKS2_KDF_TYPE_PBKDF2:
--=20
2.32.0


--yE3KUpx2BukYrdOy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEP4x8ACgkQVbJhu7ck
PpQ/1g/9EM6PVsjbyTdgy3rNWWEuk2VJrjagm4+qwr2Nt1d69NvsyQIzGw4wTnI3
ZgDQW3ddn4KhWioBusD8XOgZEySc3Q0wOh2tbjGVV235bmxUTu22Z6vhnj34BN/2
0sOFjSjRtRNh5LmfR+7HP39id2ZppljDaDNzDeRZzCEXUymt3xKtGNlASAe1IW6G
PKIYkols3GsYp406P/Fjqvu8YRJuAGv6VyrS4QineAR1Iv70pBWkQTtE7JgWBmv4
+cCs+MD88kSwxf40DEo5o0AVjrsAv6VqMp89yi3z8TRbDTtMERPr0zP5hWCkkuXd
st8FqPCunHv+afEk3q8Xn9LlJ65wXJ7XflIwbBEsdSf4cL03rx3WgPGu1sK+s8o+
JxjkYKH+GJUbDZ+uw7ngcNKUnsWNxe0Lpu+zEakkJmoWQ/GIhFf93G2yJag7mKMP
q0A/oh6+z6L2+pg91jPwAatisICYks1S5MpWKiNP+EnEGHrr2dnjfOEWq9W0Qghx
ixJtltwfVh3EIcLwitGrRhQykL1E1DG8yJyjWzsaf+6moF9uvZSHN/7JxEw3oOtB
9NQi7m4okMe3ACqLAp2z2VcvVZ1hVCp7HlTp5tK6j2FCQJYsku8tuaxuYrJ/qThz
iOraDrwHv/wo84K5J20na/xEroQYZvVudRJZj/cjBdgzjzqFAUA=
=wl50
-----END PGP SIGNATURE-----

--yE3KUpx2BukYrdOy--

