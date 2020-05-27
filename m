Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jdsBn-0008Ll-0B
	for mharc-grub-devel@gnu.org; Wed, 27 May 2020 05:17:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40244)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jdsBl-0008LW-Mu
 for grub-devel@gnu.org; Wed, 27 May 2020 05:17:29 -0400
Received: from new2-smtp.messagingengine.com ([66.111.4.224]:34049)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jdsBk-0008MW-5i
 for grub-devel@gnu.org; Wed, 27 May 2020 05:17:29 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailnew.nyi.internal (Postfix) with ESMTP id 5A8B158010B;
 Wed, 27 May 2020 05:17:24 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Wed, 27 May 2020 05:17:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=LPX24sHfs+NH4HVfUERaedQgN3g
 CEQW1fWf/KnK2NII=; b=Z1vLz20Im2sAyF8ii1aEKp2d+fFV69kdm2ts+AAg/B2
 /K+nxOL/43HwGghR1Jn2Wo447c2vzQanlB3EvHkZZUXMZ8B0qC3hEDan+gRscx0w
 DSWXpfoIlkNCX4khdy2t4+7S8T2/PyytTJBsvztO899nhPkOA/GZiyqEhaYHWSF6
 9AADbxlgV0qzHL+L18Vx25jIMwl6TFcYfpe1SHAQqkT2g41T3klgSC52G87Z8s/J
 q4hVMDsODcf7dIPDa88JdaVNSyiXD6GtMBNnyI0DYkdPTCl8MZMElV9U6oc1q7Ts
 WQq0fTRg23eOfL2V/ONonfJOqcGA+ctSM0+eNGqlBcw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=LPX24s
 Hfs+NH4HVfUERaedQgN3gCEQW1fWf/KnK2NII=; b=jddmtPbrEJfslR7lj1MsCW
 zaNbDiiBZw68IbdyOuYAdM66aIRLm6d2J/TtxGdPKDMOQ7FO4KvkPjOcTwlFuNXZ
 PAnGysp4Jf2tJhvQKL5oj/SR2SLBpTBmsxPmdkAxiCyAqpylj+2S3CD0yqN/Z/fb
 daCRumLoEpKD5qOO79OdYOMl1jQuRlvW49R5EXHeo4DKEMyLsobT9M0+j6SNLyrk
 3zuoFIsqov4V7BaJwuWHlP67f9p9J4dDkQQZfzrEHLBpgWyCPDmWpJr9I2XRURUg
 L4iTriDUUreuYezUkGi77jXFKJR6ecRTOpf8XpR/Cl1Tsnh6vZzS4mImCMMd+VxQ
 ==
X-ME-Sender: <xms:IjDOXowVlKXIqoigMjkbJKbS6ENUq-glunHB3ITSMOGuC8ezzygj5g>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedruddvgedguddtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepjeejrdduledurdelhedrvdegkeenucevlhhushhtvghrufhiiigvpedtnecurf
 grrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:IjDOXsQQbxjNZ5KT0_TihJ0B8abiHtkzuteN3L-ubARNrGlxQWLTaw>
 <xmx:IjDOXqWTapQEsSX2wkYahvviP1rWKbGzfaJu8_0PCoTKnO637i6s-g>
 <xmx:IjDOXmiHBmlCQxQA1OPGzxYFhUzKeCdDUdWU3rJ9SwUJSqtCU6-_UA>
 <xmx:JDDOXgBUjh1BGXPV9xQQjkuIal81oSc-iXd3nag8vrfn9wgsgwhIwQ>
Received: from vm-mail.pks.im (x4dbf5ff8.dyn.telefonica.de [77.191.95.248])
 by mail.messagingengine.com (Postfix) with ESMTPA id 1C996328005D;
 Wed, 27 May 2020 05:17:21 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 2356e903
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 27 May 2020 09:17:11 +0000 (UTC)
Date: Wed, 27 May 2020 11:18:24 +0200
From: Patrick Steinhardt <ps@pks.im>
To: Daniel Axtens <dja@axtens.net>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 eschwartz@archlinux.org, floppym@gentoo.org,
 glaubitz@physik.fu-berlin.de, javierm@redhat.com, leif@nuviainc.com,
 olaf@aepfle.de, phcoder@gmail.com, pjones@redhat.com
Subject: [PATCH] json: Remove invalid typedef redefinition
Message-ID: <8082aa62a53ff1f56c7edefbc8455e8b295bb76c.1590571037.git.ps@pks.im>
References: <87v9kyq7tj.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="h31gzZEtNLTqOjlF"
Content-Disposition: inline
In-Reply-To: <87v9kyq7tj.fsf@dja-thinkpad.axtens.net>
Received-SPF: pass client-ip=66.111.4.224; envelope-from=ps@pks.im;
 helo=new2-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/27 05:17:24
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Wed, 27 May 2020 09:17:29 -0000


--h31gzZEtNLTqOjlF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

The C standard does not allow for typedef redefinitions, even if they
map to the same underlying type. In order to avoid including the
"jsmn.h" in "json.h" and thus exposing jsmn's internals, we have exactly
such a forward-declaring typedef in "json.h". If enforcing the GNU99 C
standard, clang may generate a warning about this non-standard
construct.

Fix the issue by using a simple `struct jsmntok` forward declaration
instead of using a typedef.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---

Sorry for the late response, didn't notice at first that this directly
impacts code I wrote. I don't have Clang available on my computer and
GCC seems to lack the equivalent option for this, so I wasn't able to
reproduce the warning. Below patch should fix the issue, though, as we
simply avoid using a typedef for the forward declaration.

 grub-core/lib/json/json.h | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/grub-core/lib/json/json.h b/grub-core/lib/json/json.h
index d9f99454d..2e2b0bd07 100644
--- a/grub-core/lib/json/json.h
+++ b/grub-core/lib/json/json.h
@@ -36,13 +36,14 @@ enum grub_json_type
 };
 typedef enum grub_json_type grub_json_type_t;
=20
-typedef struct jsmntok jsmntok_t;
+/* Forward-declaration to avoid including "jsmn.h" */
+struct jsmntok;
=20
 struct grub_json
 {
-  jsmntok_t   *tokens;
-  char	      *string;
-  grub_size_t idx;
+  struct jsmntok *tokens;
+  char		 *string;
+  grub_size_t	 idx;
 };
 typedef struct grub_json grub_json_t;
=20
--=20
2.26.2


--h31gzZEtNLTqOjlF
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl7OMF8ACgkQVbJhu7ck
PpSuxg/9FOhqet5Coxj8CnnX7rrLbVNjc/mE81lwZ/iVi4iH+PuJVIbhfqP1MUPq
3bb7yHmBYAXsm8W2D7sIOXl6UQW9JSr7a7wzloFalY/KXWSG0DngVAw4485XWb/c
cNqozo/kc9lhqwZENjVWZanPE2bHurdSsircj/NMYNo7Vs6fK7dO3eizIE2w97NA
fxEjbmEfgd0oJSy/YHBGapTq7h3rv2+SvqkFBRbqk+HP2AYsp24pw0nHbfYG3aDl
6mrvIhEekjICqBDJ5bI9bV1hWKfhn+Ro1Rxlk3QKpWuhYM3vKYA3IkRosXZ2/Abe
c03UPr9FifNAvvE4Ya7jU1zz+HmCjsDGNBczXc9ujNewra2zkuAmp1nRMlqwo8ui
C4WSCRfLjtuuOMUTMSo4lDHTP5XONkf7jjKRFCEjWZb/L3BPpBRogoIXjXJXXYUQ
roem4tMBXp6AQzM/zqv7UnkBIG5wsMCujkUfqbmItrRf++EDW0OAeWntgF2rHgoA
1hZQ8eojjd3JLbiAUfghWz9O3K4XHWeW7HyUtqNluSEQgZ7ayZaNUz2SfzkZ2JF4
PZ6XhHQnNWM9pR0SgzYkSXbFsULQafn7iqtCZmxlLXmoxL1B6VPXBLRZ6YSSGvgS
FOpCc566ctn+RP3l9Nv6nWdYz29l7pbHu7Fd1lYN6RuoQbz9O9k=
=LwJS
-----END PGP SIGNATURE-----

--h31gzZEtNLTqOjlF--

