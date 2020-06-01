Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jfqC6-0006V5-FE
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2020 15:33:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48208)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jfqC4-0006Tt-JW
 for grub-devel@gnu.org; Mon, 01 Jun 2020 15:33:56 -0400
Received: from wout5-smtp.messagingengine.com ([64.147.123.21]:58471)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jfqC2-00025R-2b
 for grub-devel@gnu.org; Mon, 01 Jun 2020 15:33:56 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 4E9345D5;
 Mon,  1 Jun 2020 15:33:51 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Mon, 01 Jun 2020 15:33:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=Czm+gCizNxRAKGscj2pv5e6YLfR
 TwcHK8XdD/NIXoNA=; b=rndqCMZNwE9JocC2dl9pwK+pP1ny3B1Sn6R7CPrqk5n
 NaRZmGMuWgiByjVKgDgkWtUox1ay+m0PsN3Zs4j1cqu1MKNs4FyuVIIx3nJfIxGl
 jAQgMw2TkqtMMHYJGFhrMEY+YGa2VrU2ys7yTUBO8OvYTWmiJ0QZNer/f1OD6C5W
 1Iv125hBgyf2lS1tUMPBH57q6XzaFBtWDGSSgeDdNcz8+Eo1icj0cfwyaOXKe0Rs
 AvCEpjQNauZvqZSXPbpnIYDQFtWqHHfdJErxA1wO53RF4xUqHHBlKobCgh6Hb9zT
 Rj8UJ2ApdRdKJrTL6KfON+QeXZLKM3eqLCC0yfg9xgQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=Czm+gC
 izNxRAKGscj2pv5e6YLfRTwcHK8XdD/NIXoNA=; b=1lK3/UjNy3iYnP+oKe+/tF
 IzRsQ62i8AFmtP7njAHIS7dE87MrwlpgbcR/NOWK0De8ilbPJwTu10Xtt++a4U0R
 SWsBCZWiHwvOlrtrnwwUfsTtckUpa38wvgil2cclg2+EbMptIPKdA9gEdvZhljSU
 Sy6OLBRD6y201IODNrynx0selq2yIpWErczkRJOEwWuix7GDbeZLAaBp/7EwfLb7
 pxylW5TcWkI10ez4IyDZaBIRbld8D1PUZSHZQSw0HWv4hDn+zic9puL/pBOCebEc
 Z1esBtOG5mOyyChWd3RK5682zvjMDdpT4fU5RrFRAJdEtL7qWsEmm4AmjHH4D9yA
 ==
X-ME-Sender: <xms:HljVXulnszWZmgIZ4YomcoZgC2UU390YYu_ScaqUl5rMSxckPozDXw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrudefhedgudeftdcutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvg
 hrnhepheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfh
 necukfhppeejjedrudefrddvfedurddvtdefnecuvehluhhsthgvrhfuihiivgeptdenuc
 frrghrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:HljVXl2wgC2K7QNCbFZbzGSXuwkMLUq1JU3HUY3uwSw2o74zEZQLUw>
 <xmx:HljVXsr9WjH-YTsYt8tZt2fdY1BTyKS5_po8mQ6xi89JDQQFsyyhZw>
 <xmx:HljVXin33CooBrympINTGd9YwAtiD3ntmaL4IRw-PfzadgF1vWVBpQ>
 <xmx:HljVXtixVXtmWBxYzPL9RRXpBtw4zsYJEBdAtM2z6f-q_qsgo3LANA>
Received: from vm-mail.pks.im (x4d0de7cb.dyn.telefonica.de [77.13.231.203])
 by mail.messagingengine.com (Postfix) with ESMTPA id 3D9B93062499;
 Mon,  1 Jun 2020 15:33:50 -0400 (EDT)
Received: from localhost (tanuki [10.192.0.23])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 79023e4c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 1 Jun 2020 19:33:49 +0000 (UTC)
Date: Mon, 1 Jun 2020 21:34:38 +0200
From: Patrick Steinhardt <ps@pks.im>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>
Subject: [RFC PATCH 1/3] mm: allow dynamically requesting additional memory
 regions
Message-ID: <8a22ae28960778d1f536dcc01e9b989d1af674aa.1591040037.git.ps@pks.im>
References: <cover.1591040037.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="liOOAslEiF7prFVr"
Content-Disposition: inline
In-Reply-To: <cover.1591040037.git.ps@pks.im>
Received-SPF: pass client-ip=64.147.123.21; envelope-from=ps@pks.im;
 helo=wout5-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/01 15:33:50
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Mon, 01 Jun 2020 19:33:56 -0000


--liOOAslEiF7prFVr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Currently, all platforms will set up their heap on initialization of the
platform code. While this works mostly fine, it poses some limitations
on memory management on us. Most notably, allocating big chunks of
memory in the gigabyte range would require us to pre-request this many
bytes from the firmware and add it to the heap from the beginning on
some platforms like EFI. As this isn't needed for most configurations,
it is inefficient and may even negatively impact some usecases when
chainloading. Nonetheless, allocating big chunks of memory is required
sometimes, where one example is the upcoming support for the Argon2 key
derival function in LUKS2.

In order to avoid pre-allocating big chunks of memory, this commit
implements a runtime mechanism to add more pages to the system. When
a given allocation cannot be currently be satisfied, we'll call a given
callback set up by the platform's own memory management subsystem,
asking it to add a memory area with at least `n` bytes. If this
succeeds, we retry searching for a valid memory region, which should now
succeed.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/kern/mm.c | 11 ++++++++++-
 include/grub/mm.h   | 13 +++++++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
index ee88ff611..e4badd104 100644
--- a/grub-core/kern/mm.c
+++ b/grub-core/kern/mm.c
@@ -79,6 +79,7 @@
 =0C
=20
 grub_mm_region_t grub_mm_base;
+grub_mm_region_func_t grub_mm_region_fn;
=20
 /* Get a header from the pointer PTR, and set *P and *R to a pointer
    to the header and a pointer to its region, respectively. PTR must
@@ -358,8 +359,16 @@ grub_memalign (grub_size_t align, grub_size_t size)
       count++;
       goto again;
=20
-#if 0
     case 1:
+      /* Request additional pages.  */
+      count++;
+
+      if (grub_mm_region_fn && grub_mm_region_fn (size, GRUB_MM_REGION_CON=
SECUTIVE) =3D=3D GRUB_ERR_NONE)
+	goto again;
+
+      /* fallthrough */
+#if 0
+    case 2:
       /* Unload unneeded modules.  */
       grub_dl_unload_unneeded ();
       count++;
diff --git a/include/grub/mm.h b/include/grub/mm.h
index 28e2e53eb..227e8b54c 100644
--- a/include/grub/mm.h
+++ b/include/grub/mm.h
@@ -20,6 +20,7 @@
 #ifndef GRUB_MM_H
 #define GRUB_MM_H	1
=20
+#include <grub/err.h>
 #include <grub/types.h>
 #include <grub/symbol.h>
 #include <config.h>
@@ -28,6 +29,18 @@
 # define NULL	((void *) 0)
 #endif
=20
+enum {
+  GRUB_MM_REGION_CONSECUTIVE =3D 1 << 0,
+};
+
+/* Function used to request memory regions of `grub_size_t` bytes. The sec=
ond
+ * parameter is a bitfield of `GRUB_MM_REGION` flags.  */
+typedef grub_err_t (*grub_mm_region_func_t) (grub_size_t, unsigned);
+
+/* Set this function pointer to enable adding memory-regions at runtime in=
 case
+ * a memory allocation cannot be satisfied with existing regions.  */
+extern grub_mm_region_func_t EXPORT_VAR(grub_mm_region_fn);
+
 void grub_mm_init_region (void *addr, grub_size_t size);
 void *EXPORT_FUNC(grub_malloc) (grub_size_t size);
 void *EXPORT_FUNC(grub_zalloc) (grub_size_t size);
--=20
2.26.2


--liOOAslEiF7prFVr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl7VWE0ACgkQVbJhu7ck
PpQogg//Qf+C2I2akbNVHAvM0GHz2spi44jmKfcj/p5PnPQ6scqIJgOzfRHmOmTL
Okc6eys2r521jv2nCzvj6aq0u68kWcIf3mZQLi75sndvmkydFrPJw9jNBbfCe6IB
pjH/txr1f+xyoNuGZ9GaQXNufz/pQhQ3CadiIFPy/7gR9wL6kc2MIIbi3Bv+Ezr4
zGO5yuBiSaV4hvK6MEIXZFVOrfAY4Ik0/zgzKrCBINVUIHDZ0HvIHlwx67stPQtq
rpXmy9uDeCd7GBk6MSJeqNsbSVBaVUXUPPTUzkGKBY4gRfr2IbsVP79jD18v+qKs
0sNNh0PmvR0jEE3sBvkTRtMwp1t25CZRBbDSMDBSiy0Elh2waM3m9h4GvC4praYG
DHEvscgO57I3cZJ0ieCr5K4RGnfBuxBbltIJKdClva1HS05CzEqj0eE7FpEghTUc
TJES46SluSRjMwlTXehG2cofD5IN6bsfXoVpiu1eHaR3ZqYYJXiYLs8jG0cCQgvm
1OqB2c+GJBf7IaG6qD0VsHVN5ngkwwAc4DrwnByOmWtQWa2HJBzyw5Cea3W/AFIT
BDU7B/TKqMEdmv0/kL6eoj1t1NZdoLboUiMDSYqXhkSBv5XY+oZdTukTkAW1Gbm4
dna8dBaSfNs4eBEZ9ARIlKV1yhroNwm4S6SkbzxVGf9smpQN8Ho=
=zMg0
-----END PGP SIGNATURE-----

--liOOAslEiF7prFVr--

