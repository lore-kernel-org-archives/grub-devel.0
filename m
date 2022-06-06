Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ny5Hc-0008Vx-1j
	for mharc-grub-devel@gnu.org; Mon, 06 Jun 2022 01:28:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33826)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1ny5Ha-0008Tc-4l
 for grub-devel@gnu.org; Mon, 06 Jun 2022 01:28:06 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:44853)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1ny5HY-00021n-0s
 for grub-devel@gnu.org; Mon, 06 Jun 2022 01:28:05 -0400
Received: from compute4.internal (compute4.nyi.internal [10.202.2.44])
 by mailout.nyi.internal (Postfix) with ESMTP id 581685C00EB;
 Mon,  6 Jun 2022 01:28:01 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute4.internal (MEProxy); Mon, 06 Jun 2022 01:28:01 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
 :content-type:date:date:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:sender:subject
 :subject:to:to; s=fm2; t=1654493281; x=1654579681; bh=EoBeM7Qmbd
 VU8fHW70GPuWOcNyyz0xGdCtX5Y6fYwng=; b=n+1FB457Iy8/2E/30ovxkQy4D0
 46hQopHfdX8CLYjh5TbRvTR2WAXlT5gA4CrOMyhW9MFtiXG3N/klAsuS+onDELyN
 7H22cq3P1MPxEdBS8SwclwaXR9uPPV/k8PgKEIJ7xu6joILUt+qqoUvSvm9Fot2q
 MvFwWAMdltsQqW7u68qb9ngw+QVU7+W+oW9ywavB6MpkqTlCWz5hTLHTFqvS25Hi
 mCe+vQhP3ERFt+mj2agzXN4T/iIc4Y+imQ8ql21VWgOvCmN59IguDFjQvbKlCbpM
 YFkOC76GHRG4/i91vN+wrU5iCnZwq24xi8h29hmhC73N/3S/2IYTtGO5MSiw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
 :feedback-id:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:sender:subject:subject:to:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; t=1654493281; x=1654579681; bh=EoBeM7QmbdVU8fHW70GPuWOcNyyz
 0xGdCtX5Y6fYwng=; b=dkUUKjHMwaFjpiQcUCNyTrujZ84IYy64jNXpGx0sItKq
 ERS7tW8ULanq892m2X7b5q5Vf5s5YnuZzpqQDLuBo7nSOpX/aprJ6Zm9AHpqSC8y
 KAwRFvtCJenNr80SkP3XRWPg04/opVh2I5YwTgQkGl+Ff1eKUix7Wdj9X+ivLQZa
 4nNpKxyrJnXe1WoOZbVlW90lCkIUCjSLtCfSflsdOW2oZyFyQa84IjoZ4M0X+tpP
 nlAopw9Tn1+TqNZtmTehOujeFD5jsz4z5/vSFAyscBFRYAXJX34MKfY/6sSPArmb
 SQ4K8cb7EDOFIoDaXYxBystaMKAjAA8bHA/rxQd1sA==
X-ME-Sender: <xms:YZCdYlRsQi8RZWVWhH6g6IMVyuC_zlYtHBdZRxCmC1Li2YKOgA6DNg>
 <xme:YZCdYuyzAcqwcc8BCcQyC3NU5DTL-4DW9RCf3fIiEEgrvSfxyvRWgYih_ivj05vZR
 J_Ds9SJjferSMAl0g>
X-ME-Received: <xmr:YZCdYq37Twcfh7t3XwgMXexfjhlXXu1_akCpOQTYuOzyB4bdVmuvcXaLU4P4cYOwQfAAb5I_Jor2iyx88SC5Qm-wHlN7XHbJjECZZN-nun2hfVDYJIB9RyA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvfedruddtuddgleeiucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvfevuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepheeggefhieelueevudffgfevgeekfeeitedtjeeggeehtdejhedtgfefteehleeu
 necuffhomhgrihhnpehivghtfhdrohhrghenucevlhhushhtvghrufhiiigvpedtnecurf
 grrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:YZCdYtACi0fMK-tWvVuBV908M62qU4gtBwGPLJ4GMLp3T2ayt4bZ0A>
 <xmx:YZCdYujWuo4JIY7ojiQQjpCaMhBwmOjxxUgSgFKC5uBEdh40RHM2XA>
 <xmx:YZCdYhqNaHHC866FK-bxMr6nDtPOxIrVnSc18E8BO7U-lSEtPp31dQ>
 <xmx:YZCdYiaYEUP0nyot4osesHFKS-BcNVoSuI-d-2CTogCwzWAQIMTP6w>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 6 Jun 2022 01:28:00 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 482f1c46
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 6 Jun 2022 05:27:59 +0000 (UTC)
Date: Mon, 6 Jun 2022 07:28:56 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 1/2] json: Add function to unescape JSON-encoded strings
Message-ID: <c2233323ad531b1ba8c73a923a1963d373e5a69f.1654493022.git.ps@pks.im>
References: <cover.1654493022.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="aZVWy9ueofnKXH1Q"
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
X-List-Received-Date: Mon, 06 Jun 2022 05:28:06 -0000


--aZVWy9ueofnKXH1Q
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
 grub-core/lib/json/json.c | 101 ++++++++++++++++++++++++++++++++++++++
 grub-core/lib/json/json.h |  12 +++++
 2 files changed, 113 insertions(+)

diff --git a/grub-core/lib/json/json.c b/grub-core/lib/json/json.c
index 1c20c75ea..adb4747a4 100644
--- a/grub-core/lib/json/json.c
+++ b/grub-core/lib/json/json.c
@@ -262,3 +262,104 @@ grub_json_getint64 (grub_int64_t *out, const grub_jso=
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
+  if (!out || !outlen)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Output parameters are not s=
et");
+
+  result =3D grub_calloc (1, inlen + 1);
+  if (!result)
+    return GRUB_ERR_OUT_OF_MEMORY;
+
+  for (inpos =3D resultpos =3D 0; inpos < inlen; inpos++)
+    {
+      if (in[inpos] =3D=3D '\\')
+	{
+	  inpos++;
+	  if (inpos >=3D inlen)
+	    {
+	      ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Expected escaped charac=
ter");
+	      goto err;
+	    }
+
+	  switch (in[inpos])
+	    {
+	      case '"':
+		result[resultpos++] =3D '"'; break;
+	      case '/':
+		result[resultpos++] =3D '/'; break;
+	      case '\\':
+		result[resultpos++] =3D '\\'; break;
+	      case 'b':
+		result[resultpos++] =3D '\b'; break;
+	      case 'f':
+		result[resultpos++] =3D '\f'; break;
+	      case 'r':
+		result[resultpos++] =3D '\r'; break;
+	      case 'n':
+		result[resultpos++] =3D '\n'; break;
+	      case 't':
+		result[resultpos++] =3D '\t'; break;
+	      case 'u':
+		{
+		  unsigned char values[4] =3D {0};
+		  int i;
+
+		  inpos++;
+		  if (inpos + ARRAY_SIZE(values) > inlen)
+		    {
+		      ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Unicode sequence too s=
hort");
+		      goto err;
+		    }
+
+		  for (i =3D 0; i < 4; i++)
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
+					    "Unicode sequence with invalid character '%c'", c);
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
+	      default:
+		ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Unrecognized escaped charact=
er '%c'", in[inpos]);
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
+err:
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
2.36.1


--aZVWy9ueofnKXH1Q
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmKdkJcACgkQVbJhu7ck
PpRj5Q//Yp0lZQrgA1yM81YmerJtOk967a4fuWJA9t8fWpXLcMXLlz0GMf5AtZZP
2gfxtlcuzyhfBCT1H7xu4/X9Glodxf6Q6lXJ1uSfpshvYNOMuf8ODr+Y7HP7lFXw
Y0i7EknqI7BJ2jFIPjOAgi6hOjJXcyf9BUva96N8BJ9V+rPtJPlETkyzpFfIY5wk
CxLKhufsVOaGeTYinecO9Sk2B+Me3IxpZBNO6lA8uAg6j0mmZ0YcKS6rB3BMuLrS
bGJcKbcQVpesu+3+BjQ62+SUGX32N5gQBhZ6GfxO2S8+1NJgrTkCH+s0v343yVnD
NvR1/c39ual4CxphwGDlZXFsLjtt/BIEYO45Lp6tH4uVg8u5/Qm+nB/Fy6N0y9tI
giFPkaKxlOqfAyU6SFEO8DqizqeLfx87WEzEkQUPpfB6EGUNP9ToOIqd2mToMvR+
MVtPsfBI3LrzafN+9p35J7IfkdUzKyZBJjTbtSazLLv84T0Y8AQ1F0C/CgaDOsGb
GfdzuMWbPsXU/BQuW/ArbFmLF6iCm+923XTOyn9vdCUCrHJeyabGdznXc4P9taHG
HCXXj8h1R2BUpSM3S1aFPvFktOaYHR01QMsQlqEVK48CGMfybPBjZIWIjKn6EUg8
2tA69B+9/NxsKz1uOZKhI+aEVlQM0zBen53svRSHTN2ZP/bU760=
=X222
-----END PGP SIGNATURE-----

--aZVWy9ueofnKXH1Q--

