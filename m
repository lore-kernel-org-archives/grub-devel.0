Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP1dA-0004xf-Bf
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 06:20:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34724)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jP1d7-0004tf-PA
 for grub-devel@gnu.org; Thu, 16 Apr 2020 06:20:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jP1d5-0001aw-KD
 for grub-devel@gnu.org; Thu, 16 Apr 2020 06:20:21 -0400
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:55699)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jP1d5-0001ao-BB
 for grub-devel@gnu.org; Thu, 16 Apr 2020 06:20:19 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 60CD3727;
 Thu, 16 Apr 2020 06:20:18 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Thu, 16 Apr 2020 06:20:18 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=+VHdDYfqlNz0GwhFgJf0FQe0gId
 qHDTxRkg/5+ZlfAk=; b=C2WHXsKf34pK1MKT1V0nNJilcBbK5V6LFB/ZFvF2zBh
 2Wlc4iM0n63eENp0PgziwY+aEx/tIsJLDhfgtLiOS9SHWzE5aTOmPT2Vt0gA1oOw
 Gml/Lf98jH0wE+cbvdZqclGOIzuBgVJALyap1kQvKwOJLlIttCptrv2XqaXMHpZg
 ewfPjH68iamwwYzjbwJxz6VHmxzW6rZm/L8msZTmFIF0038lbMKFac70lXwwBNYH
 jbEJq9PgEQjDh9TSIYKbcSzaw409IF+hbFNp9ge7FeT/cuERdmShQrL6CT9q2lHH
 XEABhyYhfEGfRO0TeU20fna5MGoeur6E+YL4C8kTsSA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=+VHdDY
 fqlNz0GwhFgJf0FQe0gIdqHDTxRkg/5+ZlfAk=; b=dGL10aZNAdUtDYfw3TOSq3
 ScSWy7lrEKoeMkoi1tUgIi+INzfgyO6NRP8D4/j87XJUyTL83H2+vAHVOOJXxBMa
 hw0rJipxIyrzLIH0AwzmOeOFkB+RUUJaXe1wqUbJ7yi0uLQW8qvElNlCYJGnZHsR
 dB0XuHoeHN8ClgGKF04PNt4PRjS/pxQN4IG9EmgcjMx23HebidtYIQFphPJ9F8EN
 aN5a3a2ECALtjpV0J82yJ6r3vq1/zB8fP/xT7+yVpHVq3TmA8MjTzbDi5x+3uvnH
 QZm1oHaRl+whTt1Zasd/iWVKLosvs2RdI6YJjfRzd7p6t6/DYu3ZaP76ZXatIQ2w
 ==
X-ME-Sender: <xms:YTGYXmFWwrYj7yzez4t054SlW9dqBAnOgwKN0ssS5Iu-NgSbSo9_ig>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrfeehgddvjecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeejkedrheehrd
 dukeefrdejieenucevlhhushhtvghrufhiiigvpedunecurfgrrhgrmhepmhgrihhlfhhr
 ohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:YTGYXo0JjetrO1Ol8cazTAgicR8LzlpOwx73BhCt2OPCh6wwuXzIdg>
 <xmx:YTGYXoxNtsqwtlI1O_jkf2gEHCxI1i6KE3AurtKQf3TxN8x6Bb8HGQ>
 <xmx:YTGYXiHfs0MIYU1_BFDsJaMdZVV-gcC7ytkYn7bPGO0-I9eSMoO1sg>
 <xmx:YjGYXnMhCs7QMV8eP2WIDkQA7ADTg3TGuxD0-VmRmZIipUagpsT8iQ>
Received: from vm-mail.pks.im (x4e37b74c.dyn.telefonica.de [78.55.183.76])
 by mail.messagingengine.com (Postfix) with ESMTPA id 702563060065;
 Thu, 16 Apr 2020 06:20:17 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 7c69080c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 16 Apr 2020 10:20:16 +0000 (UTC)
Date: Thu, 16 Apr 2020 12:20:15 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH 2/2] json: Get rid of casts for `jsmntok_t`
Message-ID: <0403a1982c2a1dc07b78792cb713bc7e9e23b9f5.1587032061.git.ps@pks.im>
References: <cover.1587032061.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="SLDf9lqlvOQaIe6s"
Content-Disposition: inline
In-Reply-To: <cover.1587032061.git.ps@pks.im>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.24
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
X-List-Received-Date: Thu, 16 Apr 2020 10:20:23 -0000


--SLDf9lqlvOQaIe6s
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

With the upstream change having landed that adds a name to the
previously anonymous `jsmntok` typedef, we can now add a forward
declaration for that struct in our code. As a result, we no longer have
to store the `tokens` member of `struct grub_json` as a void pointer but
can instead use the forward declaration, allowing us to get rid of casts
of that field.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/lib/json/json.c | 8 ++++----
 grub-core/lib/json/json.h | 4 +++-
 2 files changed, 7 insertions(+), 5 deletions(-)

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
2.26.1


--SLDf9lqlvOQaIe6s
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl6YMV4ACgkQVbJhu7ck
PpQF7Q/7BwAJ0UVXp1UL/t35om2m6WBaH0N5HDs8kKyU/HqGX67sDul4iK4AC1F0
j8SHQmMg0dfDgtOlPz05n7k3h+Rb0tLs+/fPB+17mFIha1WdmSr+gq2VLbT0WZZe
ckqpR838djped6Mzaa6+NypMq1PJqlxnPAZR8I34kJUa4bAXUe/5xtifInsEIe9S
LbHRZKK0wDjNOA06j9k8rUI/jlBNAZcNoiBUtUPQv0MjeTkqGZuE0x9SfvXk9Rbr
oPEi5xJdhu/RKx4uaBX+AVKKnuGYZ8ymtjDUz/bruLMmdCjiSOybBXE8zpFZ9EO7
lwMb6o3RmNW2Jkccxe5ZQO7lafbmTLNeeOhb8K4lHRo6Db1kwUnJ4ablswDkAtOq
q+isqOZ3A3T1WZg01QzxwB0GNMSH58jgCr7D9ncZ+bFXkwlcdYQJADvimxBP9DkV
oLprS2Rtbqfer3y4w5rK5ovlRWRpFcvAvM2AbH3hkTOxKtPhFKORGvJdOdwcNsd5
BBjRB/6hmASjucgKuovLiZdX5IPmcflsB+GKgb0oSHN5IZX52HfWatg1F/3i1gS4
QyhOi6Bf/EKMiQEanqKs7D8s4rdtpNviosTuo5pEePq/Y08FaNu7s8ADI4EfnkGL
3VO9UCqCsqu3sWcCgkIi5qnSprTAIhlwv+SlGGR+eMfjrIlfd0E=
=ZzMj
-----END PGP SIGNATURE-----

--SLDf9lqlvOQaIe6s--

