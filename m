Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mFE10-0007V9-UM
	for mharc-grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39066)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mFE0z-0007Tb-9Z
 for grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:17 -0400
Received: from out2-smtp.messagingengine.com ([66.111.4.26]:59343)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mFE0w-0005Da-1R
 for grub-devel@gnu.org; Sun, 15 Aug 2021 07:09:17 -0400
Received: from compute5.internal (compute5.nyi.internal [10.202.2.45])
 by mailout.nyi.internal (Postfix) with ESMTP id 781B45C0088;
 Sun, 15 Aug 2021 07:09:13 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute5.internal (MEProxy); Sun, 15 Aug 2021 07:09:13 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=ovAsHrN2Lq7qPLJETX4tc/k9VgN
 c1fLzBd2rzHnWR9U=; b=QEpI/zgPcVRKqjiTGyALLN2RQeq5ySfUVrRBSg3KKEl
 GfdukwrWEW7Gk3UH3HeZZsJTeKSBXXsjXJWGeEdXT4VPgKQ58ddmwGzLzmZT8yKA
 HTectIBO6QlCWON7fp54OZ+/2gg9qu0ibsnRDCDnzrQdJqf89abTZNQfen52ITkE
 Gpyt+hMmRWNow7jbJ6Ui3VSqoitC+EHZckNFtXuHb1F4Rw9BZIy4TCTF4xHwo60d
 jfwxsVvE5YWtBISI1I7P8GABGcK6NArq6mlzJOoYioYpdm3CIcZ6+ismh+wb5uAP
 aTw2ZvdWx8ZDHL8FGYbSDeLgo39G0J0bppU7mKMJdCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=ovAsHr
 N2Lq7qPLJETX4tc/k9VgNc1fLzBd2rzHnWR9U=; b=qY75LC2jHjnxSdOSh3bT64
 g6opSQotGCTXRGHmlF1qzTzB/dm5CnD1mdTFdGX5q5IHLSrN7zce7aeBb7M2nVao
 RDRCNJKGY0ABVcSpnWOjJvIl4cyZ6IeLV/ttUsA5AlWJdj1jedkdoNIGVXbtSn/J
 kMq3qrE8KI4QnV/mbOePmaezoxCEEFq9o8x9mZieXtphLZED7y0V41NGGAxQET+1
 ae7sujFK3nKZ4NaAAxHTlXsRInUOgSkjaN7mumLWLwQvMKJ9ffdsmmWe/8Ds0ubD
 UAHAprcXwarzpckiuXlpSwUTpsgcAqdb68K8AW7Y9JI3c634ZjhFwgqtuaDsFYoA
 ==
X-ME-Sender: <xms:2PUYYSyASs70JF6bndzpkeDdZjHhSD8luxgutmEqDmBtrO0c0L7V0Q>
 <xme:2PUYYeQ2Zl2YnTO1GmiuaeTdAWRHca4NJqjBwZ5cG5ScxvS-evROVN01iEn0pQm-K
 GmPOH4Z8E6t8Lu5WA>
X-ME-Received: <xmr:2PUYYUWPZuPCxXr0Vs-jRt5eLIuH4_bi_iEqrA5ygga22cuWTOXERK9gUrX-i_4gjqRwjECBqy8Rh7MRkH0CLYUWUuqSrr0H0688tG-lAIsgOgYXmg6LABM>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrkeelgdefiecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:2PUYYYhq4iXvISNXnAPbz0sKScfEMM4Jkd-p6ZG9mixDbL5hiPjwxQ>
 <xmx:2PUYYUBQwe4Wxn0DdRuZ9pmiwln6GYoQzB_3xXAwjDMXzga6pG-V1Q>
 <xmx:2PUYYZJHT1JpkNVRnACFOKF1tcgU-S2KPe2H34KNioKCYBEHAin2cw>
 <xmx:2fUYYXMlzu0Nx6e_UiBX-IsYJjoEvCFRpEYbmXwQaOBmkyfA9QKpqg>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 15 Aug 2021 07:09:12 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 7fffa7fc
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 15 Aug 2021 11:09:11 +0000 (UTC)
Date: Sun, 15 Aug 2021 13:09:10 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Leif Lindholm <leif@nuviainc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 1/6] mm: Drop unused unloading of modules on OOM
Message-ID: <7f2738a6411eb4cb751edc305f5bd5cd852e9bb1.1629025332.git.ps@pks.im>
References: <cover.1629025332.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="SsAx+iemw+Gog1gX"
Content-Disposition: inline
In-Reply-To: <cover.1629025332.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.26; envelope-from=ps@pks.im;
 helo=out2-smtp.messagingengine.com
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
X-List-Received-Date: Sun, 15 Aug 2021 11:09:17 -0000


--SsAx+iemw+Gog1gX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

In `grub_memalign ()`, there's a commented section which would allow for
unloading of unneeded modules in case where there is not enough free
memory available to satisfy a request. Given that this code is never
compiled in, let's remove it together with `grub_dl_unload_unneeded()`

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/kern/dl.c | 20 --------------------
 grub-core/kern/mm.c |  8 --------
 include/grub/dl.h   |  1 -
 3 files changed, 29 deletions(-)

diff --git a/grub-core/kern/dl.c b/grub-core/kern/dl.c
index 48f8a7907..a62dbeebb 100644
--- a/grub-core/kern/dl.c
+++ b/grub-core/kern/dl.c
@@ -803,23 +803,3 @@ grub_dl_unload (grub_dl_t mod)
   grub_free (mod);
   return 1;
 }
-
-/* Unload unneeded modules.  */
-void
-grub_dl_unload_unneeded (void)
-{
-  /* Because grub_dl_remove modifies the list of modules, this
-     implementation is tricky.  */
-  grub_dl_t p =3D grub_dl_head;
-
-  while (p)
-    {
-      if (grub_dl_unload (p))
-	{
-	  p =3D grub_dl_head;
-	  continue;
-	}
-
-      p =3D p->next;
-    }
-}
diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
index c070afc62..e0e580270 100644
--- a/grub-core/kern/mm.c
+++ b/grub-core/kern/mm.c
@@ -360,14 +360,6 @@ grub_memalign (grub_size_t align, grub_size_t size)
       count++;
       goto again;
=20
-#if 0
-    case 1:
-      /* Unload unneeded modules.  */
-      grub_dl_unload_unneeded ();
-      count++;
-      goto again;
-#endif
-
     default:
       break;
     }
diff --git a/include/grub/dl.h b/include/grub/dl.h
index b3753c9ca..536717776 100644
--- a/include/grub/dl.h
+++ b/include/grub/dl.h
@@ -203,7 +203,6 @@ grub_dl_t EXPORT_FUNC(grub_dl_load) (const char *name);
 grub_dl_t grub_dl_load_core (void *addr, grub_size_t size);
 grub_dl_t EXPORT_FUNC(grub_dl_load_core_noinit) (void *addr, grub_size_t s=
ize);
 int EXPORT_FUNC(grub_dl_unload) (grub_dl_t mod);
-extern void grub_dl_unload_unneeded (void);
 extern int EXPORT_FUNC(grub_dl_ref) (grub_dl_t mod);
 extern int EXPORT_FUNC(grub_dl_unref) (grub_dl_t mod);
 extern int EXPORT_FUNC(grub_dl_ref_count) (grub_dl_t mod);
--=20
2.32.0


--SsAx+iemw+Gog1gX
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEY9dUACgkQVbJhu7ck
PpQ9xg/9E2CLh95L+w3TAgbclAkA6/KaVDnOy+woDUwGRv2yVxtTqMWakOSbZruD
JTFCNPQdug+HHjqGFkjsS0nBu9U+DRlb/5RTOSyK+BKEnp3f9/OlaJnvHwy1AKe1
Vhg4KdkXdmQ99ER8at7JMLs7n0KaetMegpLHVRCOuxr7VbtiGaJD1VcQS8ubIbwh
jkvzJQVmJPt4dyD1I88oB2Xm/QKLimPtMCLNcWh0fXTUBBctOS6vZiacvMlF2/HX
e7tWaNQMMayS1uZJL8B4Bl31iWFF7pm6CEZrPA4LK9Oggj7NUri+W1QLpzjUeBSw
lJ6ZMfZXccUwrdqF7NDpxPuVe7cYUUIgcHmzxHWK028JHicaeA2v7/rZxlBkFqS5
OF7JSD7ncngu8TAYFzhaHKRFouj9APY3x7q/IV1yuBOgw8yhD8T+hevoekqj8Dvg
jbxIBaWulR/IyPcCEofapIr6xGSpQxPtwQIzTnXa8yTdguf832rUG3wguHeWfHQq
uTiBYjzDMglon/ySlpPnv6z33TRZLHRcyhXeLjc9DJTgQIl3n4XZGLAf+itGTKOL
EUPTs2b30oX7wYTLgBxtPpbmtNRVxEfY1nNxDp3U9ffQHkEaKkvfrtI8Fl3dK1nB
XtjvaGDt/DfYOlWoyT9qwSsSKO7P/GRp2Fjiz5r9kISxwFuPLdA=
=jVOn
-----END PGP SIGNATURE-----

--SsAx+iemw+Gog1gX--

