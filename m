Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nvhoa-0002PL-P2
	for mharc-grub-devel@gnu.org; Mon, 30 May 2022 12:00:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37088)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1nvhoP-0002KK-LN
 for grub-devel@gnu.org; Mon, 30 May 2022 12:00:09 -0400
Received: from out4-smtp.messagingengine.com ([66.111.4.28]:52783)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1nvhoJ-0005r1-Ky
 for grub-devel@gnu.org; Mon, 30 May 2022 12:00:09 -0400
Received: from compute2.internal (compute2.nyi.internal [10.202.2.46])
 by mailout.nyi.internal (Postfix) with ESMTP id D5F0D5C01E0;
 Mon, 30 May 2022 12:00:01 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute2.internal (MEProxy); Mon, 30 May 2022 12:00:01 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
 :content-type:date:date:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:sender:subject
 :subject:to:to; s=fm1; t=1653926401; x=1654012801; bh=Ku9kc64adW
 ymmcE8vjCPZhixf1ZX/CgYbxRDhQeT4wA=; b=ehDiH+iqCavnHQBebDKqaeTUX6
 JIXJrH/EY2OrtlCYsSO+/GhfjYZPPqQtqiJqlhyoZbRAbTxmwKtrfZBuBm+1p5Wz
 WNmHuah47bDis9GAYfA/3PyLyMx+iXByUnVFu0VdSM4+Ksq6OekoBBmkYoAmD02a
 k/pz1MVd3BswMoPI8DE7ZXt8s9ntzhQ8myAzCPeZwjbdjw6XO44Xf5ai480h2IbX
 wITkqk6nJrpsXB9oiYDLI5uPexR4qALIg1IqB7uA70SCgDGfnUPHNMts4yV9NtDb
 Su+LC+xKJ9XL/cPkiPhG1VpEKbkaMXzLwuzXBN0Rwntxcnvooxs7py/591HQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
 :feedback-id:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:sender:subject:subject:to:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1653926401; x=1654012801; bh=Ku9kc64adWymmcE8vjCPZhixf1ZX
 /CgYbxRDhQeT4wA=; b=zB0VkCu23I6jjiYm8siAO+5zd3KkaU4H8hNq6B4E3ytB
 wZlGeJTsimACpxe5xEd7BT7cZ9r02JKMH8jWXcqBBvh1NTkdJ57TFj0FFPZPT4pO
 ClBO4U8Kn+nVcKkjscHWQlv8WjkwRrDhzGy0bBhHaihhUKT6T+z1KIKqXRbH/3S1
 QxB36nnOta2RSg1f4cCVyKUNSMc89JNOnbjVsstWI76V4lx+0IqiO0htYKS2ROaF
 oJYfsfZmWDoxElQAXE+chty1osZV3obiQFkLYXntfYNTj1cEbzzBoh040M1wWQdw
 alQgETfisJc7uXFhBHD4XLmEfK3wRzjCI+F/JP3yZQ==
X-ME-Sender: <xms:AeqUYhl6PQLb62rACTSHocSC6CQisLzCjhGGDvazHoHrHHVnP-m1Qg>
 <xme:AeqUYs2O4bSy0LUk2C4iFBCtm2hWrgKIXuJVDdn08DRuOeDAcxQuxuQf8Q0SXJPIL
 J6btvmnbTJ8foKZ5A>
X-ME-Received: <xmr:AeqUYnpTsgz18RuEafawAR-4TW9KXfXkpXhYk-K41lzFTztMhSqyBOMYx2Yh7jG882eGkzvKY9-SBf4X8D2VfsuzYP8JPyIyVphqNBbAZA1GQWlKn-BdJA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvfedrkeeigdelvdcutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvvefukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgeeghfeileeuvedufffgveegkeefieettdejgeeghedtjeehtdfgfeetheelueen
 ucffohhmrghinhepihgvthhfrdhorhhgnecuvehluhhsthgvrhfuihiivgeptdenucfrrg
 hrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:AeqUYhmTSKTVJh18OVYU3ksHJSlVbv6abc9kRfWfWLeK1W9jnV0MMA>
 <xmx:AeqUYv3bXqwxmZiFXQFes1DB6QBmNrN9beuuILzejiDdYc7paucJaw>
 <xmx:AeqUYguVK1LwO5J4w3v1CygqNOtZyW72wLXh4QsqlUJ-BN0nwZ5cEA>
 <xmx:AeqUYo-IqyV1A_yG_GWOPbI0Tc2a74u8tiME_2ZE61ZIHZnxjFFWHQ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 May 2022 12:00:00 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 11ab4027
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 30 May 2022 16:00:00 +0000 (UTC)
Date: Mon, 30 May 2022 18:01:01 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 1/2] json: Add function to unescape JSON-encoded strings
Message-ID: <3055f9f2fb2e2b418c037a4a3c1059b05f8b2701.1653926123.git.ps@pks.im>
References: <cover.1653926123.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="hxcT2NXnbbLSn9Vp"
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
X-List-Received-Date: Mon, 30 May 2022 16:00:10 -0000


--hxcT2NXnbbLSn9Vp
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
 grub-core/lib/json/json.c | 98 +++++++++++++++++++++++++++++++++++++++
 grub-core/lib/json/json.h | 12 +++++
 2 files changed, 110 insertions(+)

diff --git a/grub-core/lib/json/json.c b/grub-core/lib/json/json.c
index 1c20c75ea..3e5e25f79 100644
--- a/grub-core/lib/json/json.c
+++ b/grub-core/lib/json/json.c
@@ -262,3 +262,101 @@ grub_json_getint64 (grub_int64_t *out, const grub_jso=
n_t *parent, const char *ke
=20
   return GRUB_ERR_NONE;
 }
+
+grub_err_t
+grub_json_unescape (char **out, size_t *outlen, const char *in, size_t inl=
en)
+{
+  grub_err_t ret =3D GRUB_ERR_NONE;
+  size_t inpos, resultpos;
+  char *result;
+
+  result =3D grub_calloc (1, inlen + 1);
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
+	{
+	  result[resultpos++] =3D in[inpos];
+	}
+    }
+
+  *out =3D result;
+  *outlen =3D resultpos;
+
+err:
+  if (ret !=3D GRUB_ERR_NONE)
+    grub_free (result);
+
+  return GRUB_ERR_NONE;
+}
diff --git a/grub-core/lib/json/json.h b/grub-core/lib/json/json.h
index 4ea2a22d8..37a5a5f57 100644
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
+extern grub_err_t EXPORT_FUNC(grub_json_unescape) (char **out, size_t *out=
len,
+						   const char *in, size_t inlen);
+
 #endif
--=20
2.36.1


--hxcT2NXnbbLSn9Vp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmKU6jwACgkQVbJhu7ck
PpSttg//VtYRzeXCaGB8x9KTrXtLpfwl0e1LQxrCJRn08UtP+mNFzk86g/H6TndI
x3D0CUtJeNltJys1sWFTIfrgqCgsXlAQv7tKC+Gb06/VKFCwe7DvQd+tDd6I2Sb7
bBTL+DDJir5aFpyhAoBE1hxPaITJBOIYuvg/L39lbJv+AF9+3p3QP1pTjHihAbC2
9RfjPuOGkHOhcTu7wGpoKUAobRLVyx5YFmajhr8ktl1Y7H1gKK6cnce9RQ1L5O81
O+GKe9hqgnnkWL+ZoEl1X1yWyQzQykMtEqqUKaBpLd4Qm4E8JHawYzAOdDEKkoyp
oI/XE6dHsX1DTAm4GhpBjdCoTVfC/p3qJjqKMzTIRx5d59ceLWwY9GNcy/V3SJs8
lUpmCoW6yB2RaQSiRC1/HpKjqqA2+2ktI2gsgC+7b1Buga/McXK/gTL5Nj356D5o
E45e63uXlk0iPgolC/GYHHqTAa0LsPGDHKHZZxPafD4UOcXE/vdji8OU9DUvO7J7
ImHa1ABDkzP3LMiGB+bZ5g6jHd5kAyxhW87iH+d3yn1KiJapI7aQveT3QcJLxArn
h9Adg9cGIEQAPpFtsHhGBTwAH8EZuQapFoi82pP5iGqpwpBWeFhjff3uMT8ruCxI
oYK+fUefKtJ/NlvCrSu/FBFn5tVVCVLIZKtDbcMkrSqJ0HSffHo=
=5IfP
-----END PGP SIGNATURE-----

--hxcT2NXnbbLSn9Vp--

