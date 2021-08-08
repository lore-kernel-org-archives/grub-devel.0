Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mCjKi-0003SY-JT
	for mharc-grub-devel@gnu.org; Sun, 08 Aug 2021 09:59:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43018)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCjKX-0003MR-8d
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:59:09 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:51373)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCjKI-0004JX-9M
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:59:09 -0400
Received: from compute4.internal (compute4.nyi.internal [10.202.2.44])
 by mailout.nyi.internal (Postfix) with ESMTP id 8A5315C012C;
 Sun,  8 Aug 2021 09:58:51 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute4.internal (MEProxy); Sun, 08 Aug 2021 09:58:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=l1oijlAT7smdywylbw1ri3Ychda
 EfVUnAhSi3zCNvfs=; b=MSnH3Hbnljq7EY0crnQSL8BsgGiwo8WvZjN8UcU1GHp
 DKTPOwIlqwbd2/YunV7MpJNUYxXE42DXRDC6AcVZi5y+VWlrROLKkjF0DIbcEwyI
 P2tT8cH5nP2xPSb6eJQxRoSEBBmnxdxJLWZCes+BE0pZCf8Jwn6cw7TUC0T9szkr
 20SsRRwi/PrJiVl0tfrLED2VpGaMM30+vm7pYJZZAgTJRyR6/xGe8h1ofpmYwXjO
 CONeTzAqCF9H6TvhH+WlHr0r4VTelr6tSHw6DCAtfgNb4FzOpHZayutM/s54jUrU
 kmkKIBQeCRW8g4QquyGJ/adpE7yIM2qLIIfsj1+ZsrA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=l1oijl
 AT7smdywylbw1ri3YchdaEfVUnAhSi3zCNvfs=; b=fkj7lVhMZG2y6iXTpRdcO8
 T2xbB3iCEcGLfGu60NVMpGmPUoaiUOpEx3Bks4TvPPamsaJxDyuOUPjNJRObok6w
 xo1VFY9PA2rXh8ujQWgad5s4hVVdtLQoCwArP51xy21tVRvd/UFPEv6NhyhaYcTQ
 fB80HcXfXq3DdK0i3if5wuOrS7bBFwBE4649ODviljziwDwDjatSlhzdjhhIYuQN
 xfiLAZVCCR1B4icx4YFvB63kuuVhwcDfUCvGYBn+/7MyD8y4VArggXfVfCM6mwPX
 2pu4lfNbabKkUgUqBl3Lc1wDWo9Nx/BHuUH6Rw+eFauUmhqsvjO6jAUeGSoNBoaw
 ==
X-ME-Sender: <xms:G-MPYcZDaOaBGAJx8ubfmxLTg53WMWutab2jlGWZ6xCgjyxFeILUDA>
 <xme:G-MPYXbbxj2detCufOddR4P3WfjSBu390Zk9Y6GNBdf8XKs2ZTy_BYOj4ZK-6WK2T
 96X8NcmNV7i0jq4lw>
X-ME-Received: <xmr:G-MPYW_N_5KC5oaJ9Z5SYWdDpDRzBuCoTvDZBs7TQKVGI0gUl2Q6LsRJAyUIWmIrXoBPqVdM49Z-HcYjkgpmssuEw8vWOjSrB4d4vbJDi05v2Iq8le4rrQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrjeehgdejudcutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:G-MPYWqes1I1eDZ-2718u3YV1SEud1qMN8FkuWaucsy2aHoGCacWTg>
 <xmx:G-MPYXpzychisMN8kV6kBrLRdxWvyoFH4jP0OfEkUCliAYUkXIohlg>
 <xmx:G-MPYURj5Dx37OI0ZerYylgzsZY1RZpiIFo5hMFwkUwyrH25bkXfHg>
 <xmx:G-MPYbfviEBQSYVtD7DAGycMr6Gl4BQ-_CTJ8dbvujTeUsESV0Tphg>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 8 Aug 2021 09:58:50 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id d5ffe260
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 8 Aug 2021 13:58:49 +0000 (UTC)
Date: Sun, 8 Aug 2021 15:58:48 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leif Lindholm <leif@nuviainc.com>,
 agraf@csgraf.de, pjones@redhat.com, mjg59@google.com,
 phcoder@gmail.com, Milan Broz <gmazyland@gmail.com>,
 petr.vorel@gmail.com, Dmitry <reagentoo@gmail.com>
Subject: [PATCH v4 2/5] types.h: Add UINT-related macros needed for Argon2
Message-ID: <c1c8f89cea880a701dfaaa8e16c27728a472a39c.1628430731.git.ps@pks.im>
References: <eadc4bcd89070ec5468a9224bbf5fdb708d3d269.1583866610.git.ps@pks.im>
 <cover.1628430731.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Xzm9JAEWF5Bmedh2"
Content-Disposition: inline
In-Reply-To: <cover.1628430731.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.25; envelope-from=ps@pks.im;
 helo=out1-smtp.messagingengine.com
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
X-List-Received-Date: Sun, 08 Aug 2021 13:59:09 -0000


--Xzm9JAEWF5Bmedh2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

For the upcoming import of the Argon2 library, we need the macros
GRUB_UINT32_MAX, GRUB_UINT32_C and GRUB_UINT64_C. Add them as a
preparatory step.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 include/grub/types.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/grub/types.h b/include/grub/types.h
index 0a3ff1591..13b0c46b3 100644
--- a/include/grub/types.h
+++ b/include/grub/types.h
@@ -153,6 +153,7 @@ typedef grub_int32_t	grub_ssize_t;
 #define GRUB_SHRT_MAX 0x7fff
 #define GRUB_SHRT_MIN (-GRUB_SHRT_MAX - 1)
 #define GRUB_UINT_MAX 4294967295U
+#define GRUB_UINT32_MAX 4294967295U
 #define GRUB_INT_MAX 0x7fffffff
 #define GRUB_INT_MIN (-GRUB_INT_MAX - 1)
 #define GRUB_INT32_MAX 2147483647
@@ -174,6 +175,13 @@ typedef grub_int32_t	grub_ssize_t;
 #define GRUB_TYPE_U_MAX(type) ((unsigned long long)((typeof (type))(~0)))
 #define GRUB_TYPE_U_MIN(type) 0ULL
=20
+# define GRUB_UINT32_C(x) x ## U
+# if GRUB_ULONG_MAX >> 31 >> 31 >> 1 =3D=3D 1
+#  define GRUB_UINT64_C(x) x##UL
+# elif 1
+#  define GRUB_UINT64_C(x) x##ULL
+# endif
+
 typedef grub_uint64_t grub_properly_aligned_t;
=20
 #define GRUB_PROPERLY_ALIGNED_ARRAY(name, size) grub_properly_aligned_t na=
me[((size) + sizeof (grub_properly_aligned_t) - 1) / sizeof (grub_properly_=
aligned_t)]
--=20
2.32.0


--Xzm9JAEWF5Bmedh2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEP4xcACgkQVbJhu7ck
PpTcrA/+PqtqzLX54L1VYNehv8ilsLbLPLLJp6ov/sjDbKzFt/50Y1LGguTG81hF
DMjqk2NtF6FGZS494GzZyZDpNMzfEFTxEZdOsSzoq9EbuDILUZ/2UMCwmTbYX9Bd
2pZaI+ZeI+H7hI78CKAIAYRRz4dUuH0f7xnlpNzjk4XqE/2kkNwzbiwK+zhAb4Xw
zD9BfPnPqSF1YoOMGJ5nNYwEKaqRg9XRq+zim1ADQDIydt/qS3GFudlLddC2x5UR
umbP6EltWqn7jthHyK8aD924PvkiuVWlHa9kbn6ePkrkWpiXMYQyrfzlBjcoVRfw
wHE2X7LzBKTf0vgB8uCNY9rxpy44dBFXxEqknwLn1heLx7NbaRaylzdRmeDCSsDR
VlR8mF45BvLZwv4LrIT9Ok4cR3vGbYQjWs3eqCklH5R/GwDnlZnc6SwN1tdxZLk2
om2cdTS/cfz/5qodKKQGjk9rZqOV4dHAi9SwxzpafmXFRUPEJOHuDoIGIeuAofLz
4RsiSDBVAYCq+qWdkye38Ei37WlzFBJvz3DHMDUAqsjw+IWorFJBeWAerL1viCNj
SDFBAT+QuLYJS0F2h3IIzCgVJAnXMKrCLEuruhoSw4duYjOQw0fMlXgrYX30VCx6
xkdfrzE5Bh9jqr+igqqglaTD8OpF+dFMSWHTU9Ew+CtpbiLzN5c=
=YqYY
-----END PGP SIGNATURE-----

--Xzm9JAEWF5Bmedh2--

