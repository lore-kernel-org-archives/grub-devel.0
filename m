Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLqfa-0002Z2-4g
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2020 12:01:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45955)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jLqfV-0002R9-VR
 for grub-devel@gnu.org; Tue, 07 Apr 2020 12:01:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jLqfU-0007oV-LY
 for grub-devel@gnu.org; Tue, 07 Apr 2020 12:01:41 -0400
Received: from wout2-smtp.messagingengine.com ([64.147.123.25]:38639)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jLqfU-0007hW-A6
 for grub-devel@gnu.org; Tue, 07 Apr 2020 12:01:40 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 5E8B95B8
 for <grub-devel@gnu.org>; Tue,  7 Apr 2020 12:01:39 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Tue, 07 Apr 2020 12:01:39 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:subject:message-id:references:mime-version:content-type
 :in-reply-to; s=fm3; bh=bEYs/zn9kyeTpG9xuTSSouebA3seEGfFUcgFdBOb
 zDg=; b=tKHmLJ6kEUVn/5S4It1UON4QRcCdXPsgHC4iUjmtCYwP0Qw/eos2zb6e
 cbFHqXSv8ZHSXz0qJUTAj5SgCWdx40xCsxdrbZ5lLkFMaHtH9aaUa0K1hkCHve70
 iNViSOP8ndKPIeO/qVwSyvLsC8usnnWwHo62Qb8IYiqMasxasnceTtnhZWj039Ma
 2+ZDtccfpgs0y4lhQISN+EppiA0weH3OgnMJvbYAKccggSvKtwFRxUEmP8ntsPBR
 DROgayREWnv284hpRNCdKIQl4guE3h29NFFaPqHMyix3vcjYFmlfOylPqMQUcxL3
 TiPWX/y0/d0FT71m1BtaS8YPJvPjxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=bEYs/z
 n9kyeTpG9xuTSSouebA3seEGfFUcgFdBObzDg=; b=f9G3/U+KBHbeUvhXRv7Tjr
 JZaC+8ejWJLI0g9xWdSpJ6hgQG3SBd4sDiZxHwB04Y6RrxZruJWU8+iGxFmQyCRt
 Q/Nb8F9XhvBUHcjlF/x/zXm6HvQwQDKMosg5/vWnSsvGoF2lXGI7O9drqNAJosQH
 nJLLe35tD+vVA7yjPiqUHI0iSrQPHIqnYALKD6MiRfjgnG92B9O7FZrDb5ps+yla
 TpxZCZKeIShXCjoLoaAZXjH7YkwgOEtkEwUeRfgH07ITKTnKsKKjVLAUSmTKPi/o
 kE0DQKsYX03xMk2Qo7q2LVyHqB0+w6DxA490VGtTybpohkJRtKzUues0hkMxkwHg
 ==
X-ME-Sender: <xms:4qOMXql_IbPi4pVp0CJ-dfA1W7oLk8B4FzZF-X7JPuEo7S76lf7aTQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrudehgdelhecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecunecujfgurhepfffhvffukfhfgggtuggjsehgtderre
 dttddvnecuhfhrohhmpefrrghtrhhitghkucfuthgvihhnhhgrrhguthcuoehpshesphhk
 shdrihhmqeenucfkphepjeejrdduledurddvfeekrdelvdenucevlhhushhtvghrufhiii
 gvpedunecurfgrrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:4qOMXlGGFFby2BaYZ5z0IxOEVmd9zeQrcU5gPwVnCQ7hZzAWnPHluQ>
 <xmx:4qOMXkG2vMSrHKvQ2Kcw1TK6pJnYT3otNvZbCDcZqVV4Ly_GPjvZcw>
 <xmx:4qOMXs7rQw0gswTC9qkSJCTlkwIC9K5mZLIDNATJg3KinZ8rImGYNg>
 <xmx:4qOMXgi-k9FZNm68557UYtquEEzP8OXIH9ATs0fyRhUa0QOVN6r3NA>
Received: from vm-mail.pks.im (x4dbfee5c.dyn.telefonica.de [77.191.238.92])
 by mail.messagingengine.com (Postfix) with ESMTPA id 2141D328005D
 for <grub-devel@gnu.org>; Tue,  7 Apr 2020 12:01:38 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 73ab1494
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO) for <grub-devel@gnu.org>;
 Tue, 7 Apr 2020 16:01:37 +0000 (UTC)
Date: Tue, 7 Apr 2020 18:02:29 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Subject: [PATCH 2/2] json: Update jsmn library to get rid of casts
Message-ID: <b596084d45eec8d5b636b551362adb37c09536cd.1586274919.git.ps@pks.im>
References: <cover.1586274919.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Dxnq1zWXvFF0Q93v"
Content-Disposition: inline
In-Reply-To: <cover.1586274919.git.ps@pks.im>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.25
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
X-List-Received-Date: Tue, 07 Apr 2020 16:01:44 -0000


--Dxnq1zWXvFF0Q93v
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Update our embedded version of the jsmn library to upstream commit
053d3cd (Merge pull request #175 from pks-t/pks/struct-type,
2020-04-02). The update adds a name for the `jsmntok` struct, which
allows us to add a forward declaration for the struct's typedef. As a
result, we can now convert the `void *` tokens member of `struct
grub_json` to `jsmntok_t *` and remove all casts.
---
 grub-core/lib/json/jsmn.h | 7 +++++--
 grub-core/lib/json/json.c | 8 ++++----
 grub-core/lib/json/json.h | 4 +++-
 3 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/grub-core/lib/json/jsmn.h b/grub-core/lib/json/jsmn.h
index b95368a20..3178dcc97 100644
--- a/grub-core/lib/json/jsmn.h
+++ b/grub-core/lib/json/jsmn.h
@@ -66,7 +66,7 @@ enum jsmnerr {
  * start	start position in JSON data string
  * end		end position in JSON data string
  */
-typedef struct {
+typedef struct jsmntok {
   jsmntype_t type;
   int start;
   int end;
@@ -80,7 +80,7 @@ typedef struct {
  * JSON parser. Contains an array of token blocks available. Also stores
  * the string being parsed now and current position in that string.
  */
-typedef struct {
+typedef struct jsmn_parser {
   unsigned int pos;     /* offset in the JSON string */
   unsigned int toknext; /* next token to allocate */
   int toksuper;         /* superior token node, e.g. parent object or arra=
y */
@@ -154,6 +154,9 @@ static int jsmn_parse_primitive(jsmn_parser *parser, co=
nst char *js,
     case ']':
     case '}':
       goto found;
+    default:
+                   /* to quiet a warning from gcc*/
+      break;
     }
     if (js[parser->pos] < 32 || js[parser->pos] >=3D 127) {
       parser->pos =3D start;
diff --git a/grub-core/lib/json/json.c b/grub-core/lib/json/json.c
index 15c0d9949..694af4f3a 100644
--- a/grub-core/lib/json/json.c
+++ b/grub-core/lib/json/json.c
@@ -95,7 +95,7 @@ grub_json_getsize (grub_size_t *out, const grub_json_t *j=
son)
 {
   int size;
=20
-  size =3D ((jsmntok_t *)json->tokens)[json->idx].size;
+  size =3D json->tokens[json->idx].size;
   if (size < 0)
     return GRUB_ERR_OUT_OF_RANGE;
=20
@@ -106,7 +106,7 @@ grub_json_getsize (grub_size_t *out, const grub_json_t =
*json)
 grub_err_t
 grub_json_gettype (grub_json_type_t *out, const grub_json_t *json)
 {
-  switch (((jsmntok_t *)json->tokens)[json->idx].type)
+  switch (json->tokens[json->idx].type)
     {
     case JSMN_OBJECT:
       *out =3D GRUB_JSON_OBJECT;
@@ -142,7 +142,7 @@ grub_json_getchild (grub_json_t *out, const grub_json_t=
 *parent, grub_size_t n)
    * array), as well. We thus add the children's size to n on
    * each iteration.
    */
-  p =3D &((jsmntok_t *)parent->tokens)[parent->idx];
+  p =3D &parent->tokens[parent->idx];
   while (n--)
     n +=3D p[offset++].size;
=20
@@ -197,7 +197,7 @@ get_value (grub_json_type_t *out_type, const char **out=
_string, const grub_json_
       p =3D &child;
     }
=20
-  tok =3D &((jsmntok_t *) p->tokens)[p->idx];
+  tok =3D &p->tokens[p->idx];
   p->string[tok->end] =3D '\0';
=20
   *out_string =3D p->string + tok->start;
diff --git a/grub-core/lib/json/json.h b/grub-core/lib/json/json.h
index 358e4bca3..d9f99454d 100644
--- a/grub-core/lib/json/json.h
+++ b/grub-core/lib/json/json.h
@@ -36,9 +36,11 @@ enum grub_json_type
 };
 typedef enum grub_json_type grub_json_type_t;
=20
+typedef struct jsmntok jsmntok_t;
+
 struct grub_json
 {
-  void	      *tokens;
+  jsmntok_t   *tokens;
   char	      *string;
   grub_size_t idx;
 };
--=20
2.26.0


--Dxnq1zWXvFF0Q93v
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl6MpBQACgkQVbJhu7ck
PpQw0g//eE0tFTfAAPToKGIX1DnyLGY0eEghcYmF2XEcZjZryVadvGNE6ZTS0DHo
xB5Em+lhXHLihMq7dkpWzoAgnlGmGwaXeX4SVYBrEAr95uHljtAK3aJsVk/2jscJ
l9mSLYiv5nwQD2IguMdXCLkRaYH/FADH03c4eKg18uD96VJDN+Iy2pMxGJ9Pm4yD
DQN0YeMY1WxbQtaKNJ6K/1f33Ro0W6r2WwaxASfHAKevGfzyqXS9zYK66uxtQzhT
qYEaTdzle7YGu8EjiJ5s71wKSINxcVvdmrb3VRFde/N9UI5XN8UTIHw/19Tq7Abb
exDo1arHTG0ZfyjLBDjPWycOJDoWA+wCPiRZPeYCxNCYjSQJIeMCX4HShWATecXS
XG0ka7t3VuhzZUDsFgM3qTJGBBCNGi2R0Ve7EDYFGpsdZAqWDZqmXVfePnED523V
f67K0OweaCdXzjogmfyPansbJFj5Cd/y0j2tEFOmFlx5RGttIRLxfe9bLLeV05hk
W4A4gs+bwyVbuHBOHJppQYdrocVM4RUHtWo1UwULjZaoxuA5+oLi7YIn8Z+m2VDL
vV3peog+lH3J9xaU1ZWCzyNVo7yfk5FjXOgtcxO7KvLDThtMzfxeoIo32iirAEhS
gYfGOmpNNrbUqZoov/oRQ37lZ0fwglUi5DZ982U6UBptQSN1Uq0=
=6/qz
-----END PGP SIGNATURE-----

--Dxnq1zWXvFF0Q93v--

