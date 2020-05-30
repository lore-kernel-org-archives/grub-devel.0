Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jf0Xc-0004a0-G6
	for mharc-grub-devel@gnu.org; Sat, 30 May 2020 08:24:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44652)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jf0Xb-0004YL-3k
 for grub-devel@gnu.org; Sat, 30 May 2020 08:24:43 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:43831)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jf0Xa-0001Ou-1h
 for grub-devel@gnu.org; Sat, 30 May 2020 08:24:42 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id A20B95C0097
 for <grub-devel@gnu.org>; Sat, 30 May 2020 08:24:41 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Sat, 30 May 2020 08:24:41 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:subject:message-id:references:mime-version:content-type
 :in-reply-to; s=fm1; bh=QC7I6sTYAdW8f7NiA+Ny3Nlsaw37ffUPmD1QNxwp
 91I=; b=lnhWkJ1be7eNE09saoBySs60q5jaJaPQ1LdTQtpb4+cFh9b666p/ylDF
 YrQwHFdPCFXGdclCatBnn0Lyk2hRkxbUycebK5016iZ59czZK1HPbLFTN0QY9lmm
 xjy0eGNfEltMA88v7LMBNwZaG0dV4rrfPx+kqNtUAj4l2x0s6ykICJXs5drjP8E8
 rdDUArYFkxc8GUFTGmOek8nQzpnLrqOpYpx8jWGMavE+dNT4nHqbuK5jl+hcdQj3
 1NAjEg3HAAbKczSvAwlJJ9bzGvlaCb5Imumyr39i1UcKipTLgTNYNB9MzM7Ektr6
 3yt2AjryolhHRzQ5g5EGasOn9zSDQg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=QC7I6s
 TYAdW8f7NiA+Ny3Nlsaw37ffUPmD1QNxwp91I=; b=KjYaWLlfyWm/xorurLcyOj
 f3k9mLZutALNS+wXFIVBtG+976DkNyCwJWfMG/cy7cb5jAKmR7qn0QO3ZtzO+vow
 cKPm4MwNyFxQEjsc/ZphTTlsgZw0Icy2IyNgbdpCUK1nmy5GJfaQRKiSAtP4MtFS
 UThO8xPbXz3U+NjyS/hXeWD53IcEFyQvWK1DDhhcI4j76WbWvHW++PgaHtxA/fVE
 KrckiE9bpUbDHrwO8V1vzN//7SvRufVqxWqCvWSCoimtCo1Ophi0dX7firzgiJaf
 KWuXbJsrOcP3Kbs6cKzsMZwskHPyZMA+hyl/EvTeZXp/QFa7wn4nl2r9pi50SadQ
 ==
X-ME-Sender: <xms:iVDSXs4a7j3BAfSWJb8Ph8Vk1wnAmUoTbjoj1v8iM1DLJluTjXNNxQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrudeftddghedtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucenucfjughrpeffhffvuffkfhggtggujgesghdtre
 ertddtvdenucfhrhhomheprfgrthhrihgtkhcuufhtvghinhhhrghrughtuceophhssehp
 khhsrdhimheqnecuggftrfgrthhtvghrnhepheeghfdtfeeuffehkefgffduleffjedthf
 dvjeektdfhhedvlefgtefgvdettdfhnecukfhppeejjedrudeluddrgeehrddugeeknecu
 vehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:iVDSXt6ZVOwm7_id5oPqCZB0lKba4vaXtEVZvYQMxvhhCpod2VJrgw>
 <xmx:iVDSXrdPS_bOagFG2cH4pqkhFM-2NaYY3G3_rpyZrlWeKeF99SzoHQ>
 <xmx:iVDSXhLHRvtChSgqpTt-oU91phnD6jDnx1EHqKl-2JRzzQxkknMGpA>
 <xmx:iVDSXvaQ15NKsakyZEEkNfDiqRVtJJI9dPVGjWbCLILynphKGYwAow>
Received: from vm-mail.pks.im (x4dbf2d94.dyn.telefonica.de [77.191.45.148])
 by mail.messagingengine.com (Postfix) with ESMTPA id 490F9328005D
 for <grub-devel@gnu.org>; Sat, 30 May 2020 08:24:41 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 97c23f3d
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO) for <grub-devel@gnu.org>;
 Sat, 30 May 2020 12:24:39 +0000 (UTC)
Date: Sat, 30 May 2020 14:25:06 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Subject: [PATCH 1/4] luks: fix out-of-bounds copy of UUID
Message-ID: <f90a0fa3a4d75f0b091d8853de046fab57148d40.1590840835.git.ps@pks.im>
References: <cover.1590840835.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="RnlQjJ0d97Da+TV1"
Content-Disposition: inline
In-Reply-To: <cover.1590840835.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.25; envelope-from=ps@pks.im;
 helo=out1-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/30 08:24:37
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
X-List-Received-Date: Sat, 30 May 2020 12:24:43 -0000


--RnlQjJ0d97Da+TV1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

When configuring a LUKS disk, we copy over the UUID from the LUKS header
into the new `grub_cryptodisk_t` structure via `grub_memcpy ()`. As size
we mistakenly use the size of the `grub_cryptodisk_t` UUID field, which
is guaranteed to be strictly bigger than the LUKS UUID field we're
copying. As a result, the copy always goes out-of-bounds and copies some
garbage from other surrounding fields. During runtime, this isn't
noticed due to the fact that we always NUL-terminate the UUID and thus
never hit the trailing garbage.

Fix the issue by using the size of the local stripped UUID field.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
index 410cd6f84..2c730d072 100644
--- a/grub-core/disk/luks.c
+++ b/grub-core/disk/luks.c
@@ -125,7 +125,7 @@ configure_ciphers (grub_disk_t disk, const char *check_=
uuid,
   newdev->source_disk =3D NULL;
   newdev->log_sector_size =3D 9;
   newdev->total_length =3D grub_disk_get_size (disk) - newdev->offset;
-  grub_memcpy (newdev->uuid, uuid, sizeof (newdev->uuid));
+  grub_memcpy (newdev->uuid, uuid, sizeof (uuid));
   newdev->modname =3D "luks";
=20
   /* Configure the hash used for the AF splitter and HMAC.  */
--=20
2.26.2


--RnlQjJ0d97Da+TV1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl7SUKEACgkQVbJhu7ck
PpSCMg/+KA3xjiBHqFoYNYhHDVeP1dugNfQbK2i8zrJx/q77EIbVBI2vlwKsYoBP
97PfH7gYWbyqSwbA7q4034MbuJKh5dR+hqipp9vA1fOOC2wNBiBWEumVpvHAfzrB
VKFfd0KvxgDv7BTiZ7jCeuT6/bsZkjKImTrllXB4kDOtAPBS8NKYypHsGBt/EfwT
/woqOvyblg8UquJcBQJxTZxFmAvKxyTANEavJlnPqkR/sKd3Vfp68I1YK04hGHqV
9d7+Ft9sIhSHVUZ2rHQ2IOPKjwfMhWS6+uqlTodx0Uk0O0TzbUbcHJssNKCy5uUv
mhJFPII4UAKVAXfq0+ffXMOJPnpi4zj28arzSnswKsmFOZakI/82vouTH2WkL/wL
gV5mH6Kx1JEWFd+IuEH6AOssJrqM69R/y5T4q07tLsgx87fm5Qmxs0q2ROb08mdO
nmp3etGDUDJ9dpfN6jQXKXX73jj5FCG5UKWjlALQ9HNi4Oo4a0A0P3To3oXcXq1N
b2xPqCg02PV7bS0SYhbo4zZ998LNCMoyvzzR3RJtOOQDWWEtqn3ZGp26/o3qONJv
FX2q11S4ACEBhsyIbiUHbMUPt38G+xIHvDCm3MRkoDoaHEUOBo6zyEVydI91ra6I
lYVT87mTYr7PgAjkDfrZrpXHgXa2QBCesUfrHbyYfk3qZ6NdR/Y=
=0XHH
-----END PGP SIGNATURE-----

--RnlQjJ0d97Da+TV1--

