Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jf0Xw-0004o9-Bm
	for mharc-grub-devel@gnu.org; Sat, 30 May 2020 08:25:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44684)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jf0Xt-0004jN-0o
 for grub-devel@gnu.org; Sat, 30 May 2020 08:25:01 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:37267)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jf0Xr-0001Q2-Qm
 for grub-devel@gnu.org; Sat, 30 May 2020 08:25:00 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 242B45C0097
 for <grub-devel@gnu.org>; Sat, 30 May 2020 08:24:58 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Sat, 30 May 2020 08:24:58 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:subject:message-id:references:mime-version:content-type
 :in-reply-to; s=fm1; bh=bvMyMfJw1cAG76moB/5H3sibkki1opeD0NFqhHJ3
 C9k=; b=bBHD78qa2CHFuDTA23SB8uv7fETL+3cRfTYLXoZPRJ/yPVxVYEm2twiN
 5YKdFm+yLGSdQa21DsrVntRJq6JwYfcJbyIGVW66o0d8Nb9Xy2YP/SOG5TuXDlFB
 brKTlH4jEU8ISFWcrrBYoAdUh/m/y9SiZEsHkzKCxl5kcss2rEg5OdrLHXDIS4sq
 LCK1lcrzw9EFPysNNA7xEnwgnxKno7rngXcBOhRwux3ezuBdIED/XdGQMkd5+ZJb
 SLfmgILYzisPOshEVAZTumL3rFeEaHP14Ubf/Sg7fjoxaOxZlzcPPOE0PzAP2DiL
 N6F936NwdlISncn3bAWlFnBpU0S2xQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=bvMyMf
 Jw1cAG76moB/5H3sibkki1opeD0NFqhHJ3C9k=; b=k2YmCyKS/l4uBUrP4SntxN
 1zeCER0GGTt3K6pxwFsstAfl/hEVnzbP9LJbTxBWX/maw/kirSVqROOdWhZsVkb9
 eAjPy4z7jbczRIoOyIuGVo8FPqzZKEYgw4BC3iKtNZOaN9LO98hKhWx5qvPnR6rx
 Hgqfe1OCaQd1KPaAxCuGpRg5+OWTPMsAkoSfWhXkoYUSS4u07Pnfi/YEO3dxmt/2
 hd568mdRw3z11I9KCSp8jbKcBASQerIr0WnvmHHTt0rQQReaVu/QnRipZeL+Yt/1
 3PQ6YCQ47UmxC2pluB/Trd5gQPscTF+MbgTzWYoIxpI3pjSd3MAHSVGTmokbDIeQ
 ==
X-ME-Sender: <xms:mlDSXnt5ESbI_YxLwfp-v39mVDF89pcRJp0w7q8MQOKPSfr36TYbGA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrudeftddgheduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucenucfjughrpeffhffvuffkfhggtggujgesghdtre
 ertddtvdenucfhrhhomheprfgrthhrihgtkhcuufhtvghinhhhrghrughtuceophhssehp
 khhsrdhimheqnecuggftrfgrthhtvghrnhepheeghfdtfeeuffehkefgffduleffjedthf
 dvjeektdfhhedvlefgtefgvdettdfhnecukfhppeejjedrudeluddrgeehrddugeeknecu
 vehluhhsthgvrhfuihiivgepvdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:mlDSXodX79dtp5cgLABHBXl0g8_pfLB_VaM2T7SbHzbcZAJWzHZazg>
 <xmx:mlDSXqzmX7Nsv9HDCimA3YyOeMpJu4BS2Xi86L_ogSKfsw2v2MltSA>
 <xmx:mlDSXmMrh5x6ov2DRqGiAqr0bzKY65Qaw3aFcMJxCve4hgjPare2nw>
 <xmx:mlDSXldJRBNp5tyy8G-s4fv2gCNYPPfZB6cqlNlxeh4orC6nkZsKuA>
Received: from vm-mail.pks.im (x4dbf2d94.dyn.telefonica.de [77.191.45.148])
 by mail.messagingengine.com (Postfix) with ESMTPA id A141B3280059
 for <grub-devel@gnu.org>; Sat, 30 May 2020 08:24:57 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 44e34736
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO) for <grub-devel@gnu.org>;
 Sat, 30 May 2020 12:24:56 +0000 (UTC)
Date: Sat, 30 May 2020 14:25:22 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Subject: [PATCH 4/4] osdep: detect LUKS2-encrypted devices
Message-ID: <e7e5ccbbea4272a4d2819b02d0af7b17342320bf.1590840835.git.ps@pks.im>
References: <cover.1590840835.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="vkogqOf2sHV7VnPd"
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
X-List-Received-Date: Sat, 30 May 2020 12:25:01 -0000


--vkogqOf2sHV7VnPd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

While support for LUKS2 has landed already, grub-install(1) doesn't yet
detect it as an installation target. Users of grub-install(1) may thus
end up with a bootloader that cannot read the encrypted disk, rendering
it unusable.

As a first step towards auto-detection, this patch implements detection
for device-mappers LUKS2 signature. As it's mostly similar to LUKS'
original signature except for the incremented version number, detection
mostly echoes what we have for LUKS already.

Note that this doesn't yet implement auto-detection of required
cryptographic modules. This is due to some limitations in the current
implementation, where the assumption is that there's exactly one
encrypted segment and KDF for a given crypto disk. Existing
implementations for LUKS and Geli thus set up ciphers, hashes and KDFs
during the scanning phase, which isn't possible for LUKS2 as there may
be multiple ones. As a result, auto-detecting required modules will
require additional refactoring and is thus postponed to a later point.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/osdep/devmapper/getroot.c | 23 +++++++++++++++++++++--
 include/grub/emu/getroot.h          |  1 +
 util/getroot.c                      |  1 +
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/grub-core/osdep/devmapper/getroot.c b/grub-core/osdep/devmappe=
r/getroot.c
index a13a39c96..74401fd5a 100644
--- a/grub-core/osdep/devmapper/getroot.c
+++ b/grub-core/osdep/devmapper/getroot.c
@@ -148,6 +148,11 @@ grub_util_get_dm_abstraction (const char *os_dev)
       grub_free (uuid);
       return GRUB_DEV_ABSTRACTION_LUKS;
     }
+  if (strncmp (uuid, "CRYPT-LUKS2-", 12) =3D=3D 0)
+    {
+      grub_free (uuid);
+      return GRUB_DEV_ABSTRACTION_LUKS2;
+    }
=20
   grub_free (uuid);
   return GRUB_DEV_ABSTRACTION_NONE;
@@ -184,8 +189,9 @@ grub_util_pull_devmapper (const char *os_dev)
 	  grub_util_pull_device (subdev);
 	}
     }
-  if (uuid && strncmp (uuid, "CRYPT-LUKS1-", sizeof ("CRYPT-LUKS1-") - 1) =
=3D=3D 0
-      && lastsubdev)
+  if (uuid && lastsubdev
+      && (strncmp (uuid, "CRYPT-LUKS1-", sizeof ("CRYPT-LUKS1-") - 1) =3D=
=3D 0
+          || strncmp (uuid, "CRYPT-LUKS2-", sizeof ("CRYPT-LUKS2-") - 1) =
=3D=3D 0))
     {
       char *grdev =3D grub_util_get_grub_dev (lastsubdev);
       dm_tree_free (tree);
@@ -267,6 +273,19 @@ grub_util_get_devmapper_grub_dev (const char *os_dev)
 	return grub_dev;
       }
=20
+    case GRUB_DEV_ABSTRACTION_LUKS2:
+      {
+	char *dash;
+
+	dash =3D grub_strchr (uuid + sizeof ("CRYPT-LUKS2-") - 1, '-');
+	if (dash)
+	  *dash =3D 0;
+	grub_dev =3D grub_xasprintf ("cryptouuid/%s",
+				   uuid + sizeof ("CRYPT-LUKS2-") - 1);
+	grub_free (uuid);
+	return grub_dev;
+      }
+
     default:
       grub_free (uuid);
       return NULL;
diff --git a/include/grub/emu/getroot.h b/include/grub/emu/getroot.h
index 73fa2d34a..be3faf500 100644
--- a/include/grub/emu/getroot.h
+++ b/include/grub/emu/getroot.h
@@ -30,6 +30,7 @@ enum grub_dev_abstraction_types {
   GRUB_DEV_ABSTRACTION_LVM,
   GRUB_DEV_ABSTRACTION_RAID,
   GRUB_DEV_ABSTRACTION_LUKS,
+  GRUB_DEV_ABSTRACTION_LUKS2,
   GRUB_DEV_ABSTRACTION_GELI,
 };
=20
diff --git a/util/getroot.c b/util/getroot.c
index 847406fba..07ad92317 100644
--- a/util/getroot.c
+++ b/util/getroot.c
@@ -101,6 +101,7 @@ grub_util_pull_device (const char *os_dev)
       grub_util_pull_lvm_by_command (os_dev);
       /* Fallthrough - in case that lvm-tools are unavailable.  */
     case GRUB_DEV_ABSTRACTION_LUKS:
+    case GRUB_DEV_ABSTRACTION_LUKS2:
       grub_util_pull_devmapper (os_dev);
       return;
=20
--=20
2.26.2


--vkogqOf2sHV7VnPd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl7SULEACgkQVbJhu7ck
PpTI9A//VdguFrBuWxCIoK13s8n6XUdfOulgbGXjXczzu9fkqzyubpzBMUS5j+Yq
NEjp4GD3mW57/cb3dmloxcd4vCmQWQlqzcmdqjJrMHJ/rcQwi5GTYAHP2+fPV8P1
t9i4mF2XwxjIkegYdVgDG4kpd8e0VnoUhugjwXnWtUz1qo2SZFiNt4Dikj5JjQiz
ZUdiYRH0ApC0RNKxZlLKdtaVK6CQHlGsuU0O/P2cqhmEHZvc8KNUG8lhp7yOLV3e
ZVwmPy5r2MS0VMAPKIbGfVzPtuaZ9Cf/Jff4WTA5/fz0T7Kbb1U7kubdXwSTQRer
auDnjwbILYoRlXARgiqTlqpIeVNI42icv2mfYJ/BBrsU0Nno3s4sn72LulgKStsm
wjU1xwz00xZUQrcMlD1/NJamm6JsTnKtwrAjAmxyxgNVM4sb8XiHy1KRQBI1K3nV
ssrNovIneME5BQTjr8kIOUIZkyMgXm+oQRlrDlqiUtySZH1hkJPVGjSkrH1SCrrU
H51qbWyslV0qikaPmajKBiCqDLg1eCLizljrDjBOmr1JmyeLWmltL8Hg5UhF7+zH
QBDf1r4G2T6lCNfp3sa8RkHOwxnPNO3oeeNiyEnGvDMeh4YuMVFYbWg876qiG579
JD9PZy5CH504DXM3EB6q4q05vqySZEBbhiePQRkhhuY0PJH4iXI=
=GDZ3
-----END PGP SIGNATURE-----

--vkogqOf2sHV7VnPd--

