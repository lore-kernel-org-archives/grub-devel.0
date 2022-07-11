Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oAqte-0003qR-TP
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2022 06:44:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51478)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1oAqtd-0003mr-8G
 for grub-devel@gnu.org; Mon, 11 Jul 2022 06:44:09 -0400
Received: from wout2-smtp.messagingengine.com ([64.147.123.25]:36255)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1oAqta-0006nD-2I
 for grub-devel@gnu.org; Mon, 11 Jul 2022 06:44:07 -0400
Received: from compute5.internal (compute5.nyi.internal [10.202.2.45])
 by mailout.west.internal (Postfix) with ESMTP id 942CF32008FC;
 Mon, 11 Jul 2022 06:44:03 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute5.internal (MEProxy); Mon, 11 Jul 2022 06:44:03 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
 :content-type:date:date:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:sender:subject
 :subject:to:to; s=fm3; t=1657536243; x=1657622643; bh=I6ab6a5ScI
 PTylSjNvyxjzg/M5B7Jp3nY87d9JckNZ0=; b=dgn3emrpMUDiMdCE6xvmc1sAxP
 zCmPVZvD0shkYNkJ/IWCcRWeVilBZiC/t7djv1bNWlAWn5WE/FB4pLLZReLzC/P+
 jYtrl6s1ymldb41XEFOP1XEFhv2VKDrQoPv63knlMD7jG7QLFC86P10m2XOjbW3W
 usOpAXI8rebP/Tm9whDzBT7FrfzkjZ5ShNi4yeT9P/nD6szVzk+5vaIQmU2LClgn
 nYoN7MspkWv8vqsCj9vdwUDCI98jYVcpaCHyqq4VdaLmPaxu2Zi0f4RMce1SHDjH
 ObPFTqTN2s/E7Xhu6gKIdb6HnGwpHnjIagtQBX5grXSqnT5Nlyzpcje+AMYQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
 :feedback-id:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:sender:subject:subject:to:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm3; t=1657536243; x=1657622643; bh=I6ab6a5ScIPTylSjNvyxjzg/M5B7
 Jp3nY87d9JckNZ0=; b=Sq7hIEnQG/Q34BtoZC+Q+dwjWthcuF+gbf6YIRibUVw4
 nsjAKcmVDQlXz14OjFawPdyUTK1QphGRuuARI+O8+z77i2r0ehQFFeyegSR6AP6y
 y2ur8sdqYNKP+sCuGFLORG13oiP3XEvCoJ+fc5Q5cJdOYaqKXy1CQjOTxiyYxOEP
 YjBLNHGa7VBrfBY/Zy9irKeGV6ljxCVd+c4eQc64BFAFi7nMTI0DsM75D6c0teu2
 bsE6hIW/0PLBgpqfbN1bSU335yDa5In3v0Wjl3/GrJUkthEM+IJ4nS79L3qTkkf1
 nIGP4/qJVFlAyeYn64+t5M5vPBASkt/kY/3ZPfaZUg==
X-ME-Sender: <xms:8v7LYpCTaRyh8DjR-X6ITab0rAba53amF61LrjFzdc8U734PcD_sfg>
 <xme:8v7LYnhQPSR3y5A9s2NAoDJO9_adbSf5IKt-vusBDAIK6nrmT5k-RQIONakJ69CPA
 GUd_Ujx_YciIQVMSA>
X-ME-Received: <xmr:8v7LYklrZ7ogYukXbXJyi8nKTysYIYey8CHLIehn7GhovKUmbvkNn03-hHwue762mVBK1u1bHRGS-BzLflurTEk7xjwHU4sQdcQOvj0x6fW7_mtH6rC31sE>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvfedrudejfedgvdelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvfevuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepheeggefhieelueevudffgfevgeekfeeitedtjeeggeehtdejhedtgfefteehleeu
 necuffhomhgrihhnpehivghtfhdrohhrghenucevlhhushhtvghrufhiiigvpedtnecurf
 grrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:8v7LYjywm8Kc5YYIWikHmzzMMlX10kfm58tORf0KhlUhpSClU33Q4g>
 <xmx:8v7LYuS1M3ikyzkIznYGiy3XPLY0lsHSqRG6t0FUr5ewb0n-SNJXqA>
 <xmx:8v7LYmbmhYrTEhIpHFw8LXG5VAaxvWjpsZqPt8TlSiso4DB6yKNSfg>
 <xmx:8_7LYhIHiqBg-RCFfPAh0cNPpQuneyar7ngPZhrGtLAisymFkPlkrA>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 11 Jul 2022 06:44:02 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 84ca4c16
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 11 Jul 2022 10:44:01 +0000 (UTC)
Date: Mon, 11 Jul 2022 12:44:54 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 1/2] json: Add function to unescape JSON-encoded strings
Message-ID: <ebab6b092c923d41b573b9c35ca0244a550225a1.1657536104.git.ps@pks.im>
References: <cover.1657536104.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="VEd3SCzfO649/rKy"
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
X-List-Received-Date: Mon, 11 Jul 2022 10:44:09 -0000


--VEd3SCzfO649/rKy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

JSON strings require certain characters to be encoded, either by using a
single reverse solidus character "\" for a set of popular characters, or
by using a Unicode representation of "\uXXXXX". The jsmn library doesn't
handle unescaping for us, so we must implement this functionality for
ourselves.

Add a new function `grub_json_unescape ()` that takes a potentially
escaped JSON string as input and returns a new unescaped string.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/lib/json/json.c | 118 ++++++++++++++++++++++++++++++++++++++
 grub-core/lib/json/json.h |  12 ++++
 2 files changed, 130 insertions(+)

diff --git a/grub-core/lib/json/json.c b/grub-core/lib/json/json.c
index 1c20c75ea..1eadd1ce9 100644
--- a/grub-core/lib/json/json.c
+++ b/grub-core/lib/json/json.c
@@ -262,3 +262,121 @@ grub_json_getint64 (grub_int64_t *out, const grub_jso=
n_t *parent, const char *ke
=20
   return GRUB_ERR_NONE;
 }
+
+grub_err_t
+grub_json_unescape (char **out, grub_size_t *outlen, const char *in, grub_=
size_t inlen)
+{
+  grub_err_t ret =3D GRUB_ERR_NONE;
+  grub_size_t inpos, resultpos;
+  char *result;
+
+  if (out =3D=3D NULL || outlen =3D=3D NULL)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("output parameters are no=
t set"));
+
+  result =3D grub_calloc (1, inlen + 1);
+  if (result =3D=3D NULL)
+    return GRUB_ERR_OUT_OF_MEMORY;
+
+  for (inpos =3D resultpos =3D 0; inpos < inlen; inpos++)
+    {
+      if (in[inpos] =3D=3D '\\')
+	{
+	  inpos++;
+	  if (inpos >=3D inlen)
+	    {
+	      ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("expected escaped cha=
racter"));
+	      goto err;
+	    }
+
+	  switch (in[inpos])
+	    {
+	      case '"':
+		result[resultpos++] =3D '"';
+		break;
+
+	      case '/':
+		result[resultpos++] =3D '/';
+		break;
+
+	      case '\\':
+		result[resultpos++] =3D '\\';
+		break;
+
+	      case 'b':
+		result[resultpos++] =3D '\b';
+		break;
+
+	      case 'f':
+		result[resultpos++] =3D '\f';
+		break;
+
+	      case 'r':
+		result[resultpos++] =3D '\r';
+		break;
+
+	      case 'n':
+		result[resultpos++] =3D '\n';
+		break;
+
+	      case 't':
+		result[resultpos++] =3D '\t';
+		break;
+
+	      case 'u':
+		{
+		  char values[4] =3D {0};
+		  unsigned i;
+
+		  inpos++;
+		  if (inpos + ARRAY_SIZE(values) > inlen)
+		    {
+		      ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unicode sequence to=
o short"));
+		      goto err;
+		    }
+
+		  for (i =3D 0; i < ARRAY_SIZE(values); i++)
+		    {
+		      char c =3D in[inpos++];
+
+		      if (c >=3D '0' && c <=3D '9')
+			values[i] =3D c - '0';
+		      else if (c >=3D 'A' && c <=3D 'F')
+			values[i] =3D c - 'A' + 10;
+		      else if (c >=3D 'a' && c <=3D 'f')
+			values[i] =3D c - 'a' + 10;
+		      else
+			{
+			  ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT,
+					    N_("unicode sequence with invalid character '%c'"), c);
+			  goto err;
+			}
+		    }
+
+		  if (values[0] !=3D 0 || values[1] !=3D 0)
+		    result[resultpos++] =3D values[0] << 4 | values[1];
+		  result[resultpos++] =3D values[2] << 4 | values[3];
+
+		  /* Offset the increment that's coming in via the loop increment. */
+		  inpos--;
+
+		  break;
+		}
+
+	      default:
+		ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized escaped char=
acter '%c'"), in[inpos]);
+		goto err;
+	    }
+	}
+      else
+	  result[resultpos++] =3D in[inpos];
+    }
+
+  *out =3D result;
+  *outlen =3D resultpos;
+
+ err:
+  if (ret !=3D GRUB_ERR_NONE)
+    grub_free (result);
+
+  return ret;
+}
diff --git a/grub-core/lib/json/json.h b/grub-core/lib/json/json.h
index 4ea2a22d8..626074c35 100644
--- a/grub-core/lib/json/json.h
+++ b/grub-core/lib/json/json.h
@@ -125,4 +125,16 @@ extern grub_err_t EXPORT_FUNC(grub_json_getint64) (gru=
b_int64_t *out,
 						   const grub_json_t *parent,
 						   const char *key);
=20
+/*
+ * Unescape escaped characters and Unicode sequences in the
+ * given JSON-encoded string. Returns a newly allocated string
+ * passed back via the `out` parameter that has a length of
+ * `*outlen`.
+ *
+ * See https://datatracker.ietf.org/doc/html/rfc8259#section-7 for more
+ * information on escaping in JSON.
+ */
+extern grub_err_t EXPORT_FUNC(grub_json_unescape) (char **out, grub_size_t=
 *outlen,
+						   const char *in, grub_size_t inlen);
+
 #endif
--=20
2.37.0


--VEd3SCzfO649/rKy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmLL/yUACgkQVbJhu7ck
PpTrXQ/7BylVs4iqiMdrz1e4tOYdRk+/xFPYGYfre3Pb6lObuOlsW33kfhdi/F6H
Nr+n8VqQajdB7g7IJa0Dg5ZCBBOT+hZLOZlSsQEea7MFrpTrNAuwL8c8DLnvKZFH
Sg50y/RP9pZvrSR6Yy+juS7TelWASVhFThR/1BU8tkh9DHqaFb+il6hiMSPJQ+YM
1Ngv1JHwWFS4dQbdEq16DUgezOBL73NNbW/0WukfpM/qWeM6lKVr7RnayrGFWuIQ
U4/xMXLYPIKRIiCrZu6TE3mjIuOEH4lLPUUog4oDrwjOKzmyyRWfwgdMiXIGYsno
wuIxNW18748Lht83dsnfy4LfB4QZ5R1sss28n9FBKHMCQifCor9oimPmLyASjrPV
E6qfLTHVP0mr22zlYswVKQcVtKzNIC7goitr4sCXl7rgZ8S6cq2O2x/BTM8ucXHv
rJvfYkhZzLit6o2dkiOvWNbah5JgrjC6G1dyi7yLcESpqAjXzU9kQWZIBBI/MI0G
3b5unFHG3FaAZyJxqZhC6QtYagVnJQAOvx7Xw4F/W7GglV8vy1BF78Lfo1nTZafA
1n7k0SbiN2AhV8Sw+6NycsKfnNHnLem32beBdHrC+wtzzh36Bk8Z2jzuz7q+eduY
2cJx7qAJUm9iqy3vRSLwFv/DD6502VkEJJzx1Ekr1rfwCUXggZg=
=F8eu
-----END PGP SIGNATURE-----

--VEd3SCzfO649/rKy--

