Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oNcOc-0006bc-BE
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2022 11:52:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54578)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1oNcOY-0006X6-Mc
 for grub-devel@gnu.org; Mon, 15 Aug 2022 11:52:52 -0400
Received: from wout2-smtp.messagingengine.com ([64.147.123.25]:60485)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1oNcOW-00018y-Ko
 for grub-devel@gnu.org; Mon, 15 Aug 2022 11:52:50 -0400
Received: from compute2.internal (compute2.nyi.internal [10.202.2.46])
 by mailout.west.internal (Postfix) with ESMTP id D19203200933;
 Mon, 15 Aug 2022 11:52:46 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute2.internal (MEProxy); Mon, 15 Aug 2022 11:52:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
 :content-type:date:date:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:sender:subject
 :subject:to:to; s=fm1; t=1660578766; x=1660665166; bh=VJREo7ccV0
 6AabQZtPfFmedoaXV62XsVuFfjzfgmKLc=; b=E/ciRevABx3jJTFevvRNYohyDB
 fBrCJfDmTWt7takS9m5RLQrEpz+i/BkvPunIRIYgXSLE6Ys5sNq92A++/Z0/aEBA
 2NBFtl6kjkdtarq/8wp4NjBybpuUj5iEY8S/3aoWL0CoxJjgDlNfoiO2RD3JhSyt
 1cdRRsIxhxpZopKpjDgiLZIaBnDURO2+KCqT2ViOxrFmqPyuIuFnF9Pfw/qHtQLT
 7mc77EY/0H1JO+qdHPqjz0gzNGys+1hpsyJXwdd+yXPQWyB9yATZU++FA0lWkQ9I
 QWSjvSOmyorH+VR07Fk/N1ZzFurnMX42mtk5QdRphQUllr4xFVzxscjPCzvw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
 :feedback-id:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:sender:subject:subject:to:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1660578766; x=1660665166; bh=VJREo7ccV06AabQZtPfFmedoaXV6
 2XsVuFfjzfgmKLc=; b=wWvAFSu6nXO5iMMTM/k+U1js6HAtozDwOYfw8NvblIiC
 5BC6xDdR+F0EcbIuce+v8cQmXbWk49tC4lKLFkvzi0qLlptrUjBDS6EOnHM/Xslb
 Z3c2Lgl/Tif6wWXQlkRyqfKB2Uepp/rf16dnGJPysxMVOlcEg+GZpXBR9NnfLip7
 XZFTLXDCrSQ4Q6GZMDlBYfuUGy8LYsQd+/yeD3puLrPGgZjWbHcCnJfO4B9DPDNr
 Hh+3O0f8ew1FXiY+j5LZixktI04Jb2MSPLaJU4Zbn7774awPJgKZYbDZlD2us9j6
 jx/GeldbL/NOSwz7S2Ggg91GZ7lYuwynrLfMQsiuCw==
X-ME-Sender: <xms:zmv6YgoF52IZRXR6vZ51Nw3DQRU0sQvu_HJGyoO2d3L5c9V9SPtbfg>
 <xme:zmv6Ymo9EkSQjFfSUsa3QNfz116tieBSNED3Djxb4uYxhg7SB5MSVHku69PFJlOhQ
 LR94oNEfz4R2Zjt4g>
X-ME-Received: <xmr:zmv6YlO6CeBuCMx7sku2I9ae3kfOQlNRfoRo0ERSc_kSwQ4BwdWFJOzVgNRSQLeLyfLLTu4ZOyIFzgVUdpq4u0kEb9eBZQcT5MTgEbz6pS_JjY5CxsJ57XM>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvfedrvdehvddgleehucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvfevuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepheeggefhieelueevudffgfevgeekfeeitedtjeeggeehtdejhedtgfefteehleeu
 necuffhomhgrihhnpehivghtfhdrohhrghenucevlhhushhtvghrufhiiigvpedtnecurf
 grrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:zmv6Yn5T8iSQfdQgMkyKfVIKT_Vl_8XoO7A53OPNS_j_9T3OLoEEww>
 <xmx:zmv6Yv6EnOrQ8gOP5cBpNU_gKeMzKtQ2iV2w7Y-zmKN6UwXW1OLegA>
 <xmx:zmv6YnhwL-NOecRUWj3lYB8-1yGOWy-pA5_mM2w4FPde7cSURtqCMg>
 <xmx:zmv6YvHzRyzomFEpg-xI6NrZxfwvr0qnz3mZFcT6u-0W1cXJSolrYQ>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 15 Aug 2022 11:52:45 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id eeacacde
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 15 Aug 2022 15:52:44 +0000 (UTC)
Date: Mon, 15 Aug 2022 17:52:59 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v6 1/2] json: Add function to unescape JSON-encoded strings
Message-ID: <c44675566cc50a04186c1bc9c246baecf196c4d6.1660578567.git.ps@pks.im>
References: <cover.1660578567.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="hzJbWaEeYgoGt7M2"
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
X-List-Received-Date: Mon, 15 Aug 2022 15:52:52 -0000


--hzJbWaEeYgoGt7M2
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

Reviewed-by: Daniel Kiper <dkiper@net-space.pl>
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
2.37.1


--hzJbWaEeYgoGt7M2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmL6a9oACgkQVbJhu7ck
PpTS1A//aRmJa7WIHhBEEjiYWBVtfoLEtjslZu76shQWY6xT7zenE6Pnbn478+pe
h37ouYD8vlZ6j1XvvVYH6lq7hnwUN5+1PUGjXoNYNwjmyfeCJmKuXzCRauWD/WxA
H1Qgqmn3Tmkk1HpJlsnQvZ39pJ3wtoxRjVy0nzQB/1kSMWTqvyh0FREwEFGBUUIZ
OjYCkuis+XNGfDWPy3GBycobtjDs0q3F8J4cAfRNeT+T41WZgQ5th/6kdmjUZ1D0
yUOb8vdcWm6IebIlh9AutKYASuwjFFdPqJlsqBoqBZaGFVCXzl8AYzTh+ro+T60n
YUaENlpjdXb1KsxQR7dvAGivSZpVCDvMFv3+m6h1IeFnyX/pGEKhsDYq1ksKWXJO
c7P7fYr8ctTZgJ7R2yDzXctMyWdB5S11pyrhHnbJskCUWmwVRwr6GmxE/2Vnghvb
vnqSuBhp3EGR52XbHCKID1Kju7zySDbb1I5+2QNnXA7nRbuq4OWTIvPPdU4yJ+YN
4VksTWDiB/vURviSVqyrgij9/TATFrONhsUEbvQoa0eNnL8FXsR+f+vL7c0EnMxo
3W0DC+xnr/PyB1pGz4JiHIYk5L2OQ8fRhKxJUp5fZvr1qin66hFU+ogK5pXGs4JC
rPiJI2JhctFZ2sJOx9B7O9To2WKTVm9hGjkL2o+shRtz8erHHt8=
=wkyX
-----END PGP SIGNATURE-----

--hzJbWaEeYgoGt7M2--

