Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mCiu7-0002Q9-08
	for mharc-grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37136)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCiu2-0002ON-3H
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:46 -0400
Received: from out5-smtp.messagingengine.com ([66.111.4.29]:37755)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCiu0-0002Ws-9R
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:31:45 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 96BCC5C0109;
 Sun,  8 Aug 2021 09:31:43 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Sun, 08 Aug 2021 09:31:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=Y4j4IuVYT0OmqkTeuAWFBXmB4zj
 ulxN9Bo1dhErKqVE=; b=ViJ2gDiHipBBJZyk3WB+quEuB196QGFTTQcATd/M9VN
 urtwasCI6zQjArft6wvOwz3gLpWKnohK5hAdO7F8EploWVot0WeFfF5mWBNz5Wxn
 J4N1RpbbJtazT1BIDKFNCh8LG32sSpNGQomkf43YO8VHThpuXn7qVYfAz3pRn7FT
 1B52iWQI5kDDf7MUoVyWtjW7rvafkZWTNEIDbh8bmI9RHO0MY65SwXvkPq29u7sm
 Q9SpchAXEa1Ph+2H9/upRrIwW26jPWQonDyfjtvpB/J6OL9+6R9agVojwJoEYY94
 rrcSK7ZdcRyBoMlQXp3fPcNSmxAKsZJ3wQ56B8+2afQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=Y4j4Iu
 VYT0OmqkTeuAWFBXmB4zjulxN9Bo1dhErKqVE=; b=SUByZz72hMv3uSsmS6ISiO
 NwuEUxWlgFrU8EaRUPo2oTwyZeDJLQQZ8XFYBznRc1isM75jkrwZmL/QzoanoXEY
 m0uD4LPAhYaTai88ado4V0kpASekxvk1lxCXuKHmYDCn1SuYZaExdKl5KznFiKv0
 +8YqO6YS48tCVl++pNfnzxccVVqKjUbfJTX5oI9Z1YvUS/bSNaCYykb5MFrvn81t
 5OcKgJFCmVWuHPcPcU+Ck0984W7vocHH9Ybpv0VF+fli7NfOGgrTQzctNZk2hE4a
 48zSIucHle3gQRCs6yoPz6hVTCG+dQPZcR2jFk1e+9OvvbFVjLqv6C9IIySh52hg
 ==
X-ME-Sender: <xms:v9wPYYYipnX7-CC4_C7684_nfBZ5_rc61WRwDqTk82kuujUBrqtQsA>
 <xme:v9wPYTYzP6owqsZVMYRBp-BzqM1HzAfCzGShQGF0GYDeVxcyABrrPgy5BUeNLYllU
 fyhOJMpCQOWbjQwRg>
X-ME-Received: <xmr:v9wPYS-qE0ZXo856tW_ODM_pbVxctvDqrq4_eKJgeOoOe4W5V9QmCo2lJINidHw0JOZcwICl6-fo1ksGvoomoqfeJmYKYo6w3uYwPeuBFOFx0NxZS2GxKQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrjeehgdeigecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:v9wPYSocfWt2CD0T2Cm4HUiiTLM5YBWdU8LMuLnJATZV-xa6Ah1NBQ>
 <xmx:v9wPYTp-jsqODrQms0x-ZgNKMBzJzSfaY2-b9gmO-P75DIiQnfYKvg>
 <xmx:v9wPYQR3cm50AZwsh_7B3KVmWrOBe6oQ2gWrcedOl3l2CUHfe6ws_g>
 <xmx:v9wPYa1Y8Z1o7gMezYQMWG5EjjECZF8qc--Wuqb-Lf-fHa9Kec5Jhg>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 8 Aug 2021 09:31:42 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 899ccdd0
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 8 Aug 2021 13:31:42 +0000 (UTC)
Date: Sun, 8 Aug 2021 15:31:41 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v2 1/4] mm: Allow dynamically requesting additional memory
 regions
Message-ID: <cf709a8a1962e5047a667d79b7df1e255c4b5016.1628429274.git.ps@pks.im>
References: <cover.1591040037.git.ps@pks.im> <cover.1628429274.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="i2rp2blJliCD/XNS"
Content-Disposition: inline
In-Reply-To: <cover.1628429274.git.ps@pks.im>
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
X-List-Received-Date: Sun, 08 Aug 2021 13:31:46 -0000


--i2rp2blJliCD/XNS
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
index c070afc62..3c003a2f9 100644
--- a/grub-core/kern/mm.c
+++ b/grub-core/kern/mm.c
@@ -81,6 +81,7 @@
 =0C
=20
 grub_mm_region_t grub_mm_base;
+grub_mm_region_func_t grub_mm_region_fn;
=20
 /* Get a header from the pointer PTR, and set *P and *R to a pointer
    to the header and a pointer to its region, respectively. PTR must
@@ -360,8 +361,16 @@ grub_memalign (grub_size_t align, grub_size_t size)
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
index 9c38dd3ca..deff15f17 100644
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
 void *EXPORT_FUNC(grub_calloc) (grub_size_t nmemb, grub_size_t size);
 void *EXPORT_FUNC(grub_malloc) (grub_size_t size);
--=20
2.32.0


--i2rp2blJliCD/XNS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEP3LwACgkQVbJhu7ck
PpTHfA/8DFiSLifw05AYUCHNHmFRwe++K5kBvs/IXNdyipRflcPr1plJB99Zrnrq
hdoEGrrFxcm9OW5q3mH0XJazK61NX1V2mtpUGnTuvHxtNaLVP0TGzeb5/7PUR4P/
Rra4C9NaoVcDBmtr2Vqiqdjx04Ai8KnhyUOK/zwdEJIFW0xm8YLd22N2pHAUFoAF
5zKSWuAha4Y/W61aMrj5FZgpt3VZP8XD/71yxFjcUP5hMNyIAyBdWHi+SWbqXYgG
AIB/0jlRsTL59k44getpRplZewhl1uAiGEy1VxxotBR87ad/7hAME5nGjTwrLVEO
1hJOzqQrcEec+IIsB3QEH0gypklrzYKVPopzhOKOEb5iAQB1VRjkckzN2YAra9dL
rtLcfhm95SU+xxu+E8biYPLUbeUHoeyDov+x8AIuxXvaD/euFhBBe3qNgy84lDYt
eiaSeCmnTvCMEdveZv6c5iG7q+9KvynxpyGoRyNxvbn1KR1dnRy6TZRXBojmBwUk
6JX4RUjMDILCXIS9ym2zca/si3JPD0kgnGK93GFdQ+1xaPybPDA6QK9eU4AS97HE
FlqKnlMFNmd2dpCsNxZxEjmquDmsLrQWH5mt9MMqqD0XPCV36YQNEx60tEpHofDq
4zvn48sE4BI1+dGl3svfydQeO/iTF+bt2pl+4jud8A8lt/JYZJM=
=25LU
-----END PGP SIGNATURE-----

--i2rp2blJliCD/XNS--

