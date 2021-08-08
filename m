Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mCjKp-0003Zy-R7
	for mharc-grub-devel@gnu.org; Sun, 08 Aug 2021 09:59:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43440)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCjKk-0003Sw-78
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:59:22 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:38511)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1mCjKS-0004ar-Rn
 for grub-devel@gnu.org; Sun, 08 Aug 2021 09:59:21 -0400
Received: from compute2.internal (compute2.nyi.internal [10.202.2.42])
 by mailout.nyi.internal (Postfix) with ESMTP id 57F855C0135;
 Sun,  8 Aug 2021 09:59:04 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute2.internal (MEProxy); Sun, 08 Aug 2021 09:59:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=NsJM6h7MRLlw1jGqeuhAPZRFOlQ
 91+xPyE/XOTzxerk=; b=siFKw0Ge7Z84i5x9Dr0cJEgC7tE0753fsEJ9EctXmjI
 LJKc+WmKJcQuMeGSO1lXtaymxmICwh3ScRCvLv2Y6erNC2SS8SKIEtxxzsH+HExB
 gzhLmCQhzQ2AmW2g8LrripEppzPDmHPG7xAkxipLQhfoV///ECRBHRddCnH9gWIs
 2MkbVTy1i7DqryEKUPNf3IKeWx7lzAz2zJoaKA8KZDXALdkTfXV3U5gzmaO/2N36
 DwajHaUzwQMb/jln0S5ugH3Fugv0MBbfa4OU4HuFYQofur9fGY2xST2W8PEP4RBe
 ffPTmQCbncVkbB4nczZeJSJByGXDLdYD9Eglbt6HOcQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=NsJM6h
 7MRLlw1jGqeuhAPZRFOlQ91+xPyE/XOTzxerk=; b=sOoZWZMFPGN0p32vTrJhot
 hysGKOAzKYKPFQNW06RpjinTOu4huungXqWdS+FTmotJOT6YWlAyEcKG7bxkI2Wu
 UZ2uZgAs6qiqlOURMa6C5RrKuwQ2xKQBQEWHhb6J1uE/NotTmnpYnpoL50G6rrPk
 HdUfa16fekrSv4t5Iq/S3AZhwKrIQ99H7gQly3dg8A/jZTaQORSRLyIE2ItlLTD8
 GiRgGPMYQM7J8FGKly5Gy1E359zIl14JQoGi9bjR3/M77z6nChixCMcwxyvwxk0r
 mE+CC3q9d2ybSG8z1DNLl5eV1Q+qEuRM1tSL9QfV50iJ3QkQUGEycexUIcXc4RUQ
 ==
X-ME-Sender: <xms:KOMPYTMnAMGywpXWJRacbvUnVjvSimIqAEJS1eVia6RMS5ARjOg1MQ>
 <xme:KOMPYd-eQvUzX2nwm3FaGc5YmiYUTvjNVG5-Lf7kUr2_B8hH_I5bchleooBOCnDSS
 pRTgKPPfpS07IGlTw>
X-ME-Received: <xmr:KOMPYSRXDhcUNmaWbvG87spPDR6iU4CONCZrD2UrQcImNwUAjFbkUEwpDfNeZjLtpP04C1QC1A1zQA1HvNit-ySU5ysmAR0moN_iBl-rSS0rzpZXEGO3uA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvtddrjeehgdejtdcutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpeffhffvuffkfhggtggujgesghdtreertddtvdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecuggftrfgrthhtvghrnh
 epheeghfdtfeeuffehkefgffduleffjedthfdvjeektdfhhedvlefgtefgvdettdfhnecu
 vehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:KOMPYXveeIVVl9BhWeHDQlE550kHA_4gLgxhSRJPZBZr9x8sRO5z2Q>
 <xmx:KOMPYbcAAWy7hy4sp8135eLAXu33A8BAxJp4pRWQus9GUecY_rxZTA>
 <xmx:KOMPYT1UrL4FIeq6LL97SEwUcDzwTWaARqHH6SdXzJ1R9OnHk2687w>
 <xmx:KOMPYaxQUSvu1_eJUq0J-r4fdhPDDOGK_MGe4VwtcXjUcbU8BsJAcA>
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 8 Aug 2021 09:59:02 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 1467d045
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 8 Aug 2021 13:59:02 +0000 (UTC)
Date: Sun, 8 Aug 2021 15:59:01 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leif Lindholm <leif@nuviainc.com>,
 agraf@csgraf.de, pjones@redhat.com, mjg59@google.com,
 phcoder@gmail.com, Milan Broz <gmazyland@gmail.com>,
 petr.vorel@gmail.com, Dmitry <reagentoo@gmail.com>
Subject: [PATCH v4 5/5] luks2: Support key derival via Argon2
Message-ID: <f733e61bd9a805eb610815baf6ccde854eec86e8.1628430731.git.ps@pks.im>
References: <eadc4bcd89070ec5468a9224bbf5fdb708d3d269.1583866610.git.ps@pks.im>
 <cover.1628430731.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="0TSu/2xtCuahNut6"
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
X-List-Received-Date: Sun, 08 Aug 2021 13:59:23 -0000


--0TSu/2xtCuahNut6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

One addition with LUKS2 was support of the key derival function Argon2
in addition to the previously supported PBKDF2 algortihm. In order to
ease getting in initial support for LUKS2, we only reused infrastructure
to support LUKS2 with PBKDF2, but left out Argon2.

This commit now introduces support for Argon2 to enable decryption of
LUKS2 partitions using this key derival function. As the code for Argon2
has been added in a previous commit in this series, adding support is
now trivial.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 Makefile.util.def           |  6 +++++-
 grub-core/Makefile.core.def |  2 +-
 grub-core/disk/luks2.c      | 13 +++++++++++--
 3 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/Makefile.util.def b/Makefile.util.def
index f8b356cc1..39fe9cb7c 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -3,7 +3,7 @@ AutoGen definitions Makefile.tpl;
 library =3D {
   name =3D libgrubkern.a;
   cflags =3D '$(CFLAGS_GNULIB)';
-  cppflags =3D '$(CPPFLAGS_GNULIB) -I$(srcdir)/grub-core/lib/json';
+  cppflags =3D '$(CPPFLAGS_GNULIB) -I$(srcdir)/grub-core/lib/json -I$(srcd=
ir)/grub-core/lib/argon2';
=20
   common =3D util/misc.c;
   common =3D grub-core/kern/command.c;
@@ -36,6 +36,10 @@ library =3D {
   common =3D grub-core/kern/misc.c;
   common =3D grub-core/kern/partition.c;
   common =3D grub-core/lib/crypto.c;
+  common =3D grub-core/lib/argon2/argon2.c;
+  common =3D grub-core/lib/argon2/core.c;
+  common =3D grub-core/lib/argon2/ref.c;
+  common =3D grub-core/lib/argon2/blake2/blake2b.c;
   common =3D grub-core/lib/json/json.c;
   common =3D grub-core/disk/luks.c;
   common =3D grub-core/disk/luks2.c;
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 3a004e88c..e5e5b216b 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1197,7 +1197,7 @@ module =3D {
   common =3D disk/luks2.c;
   common =3D lib/gnulib/base64.c;
   cflags =3D '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
-  cppflags =3D '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I$(srcdir)/lib/json';
+  cppflags =3D '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I$(srcdir)/lib/json =
-I$(srcdir)/lib/argon2';
 };
=20
 module =3D {
diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 02822c777..2ec0d4116 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -27,6 +27,7 @@
 #include <grub/partition.h>
 #include <grub/i18n.h>
=20
+#include <argon2.h>
 #include <base64.h>
 #include <json.h>
=20
@@ -448,8 +449,16 @@ luks2_decrypt_key (grub_uint8_t *out_key,
     {
       case LUKS2_KDF_TYPE_ARGON2I:
       case LUKS2_KDF_TYPE_ARGON2ID:
-	ret =3D grub_error (GRUB_ERR_BAD_ARGUMENT, "Argon2 not supported");
-	goto err;
+	ret =3D argon2_hash (k->kdf.u.argon2.time, k->kdf.u.argon2.memory, k->kdf=
=2Eu.argon2.cpus,
+			   passphrase, passphraselen, salt, saltlen, area_key, k->area.key_size,
+			   k->kdf.type =3D=3D LUKS2_KDF_TYPE_ARGON2I ? Argon2_i : Argon2_id,
+			   ARGON2_VERSION_NUMBER);
+        if (ret)
+	  {
+	    grub_dprintf ("luks2", "Argon2 failed: %s\n", argon2_error_message (r=
et));
+	    goto err;
+	  }
+        break;
       case LUKS2_KDF_TYPE_PBKDF2:
 	hash =3D grub_crypto_lookup_md_by_name (k->kdf.u.pbkdf2.hash);
 	if (!hash)
--=20
2.32.0


--0TSu/2xtCuahNut6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAmEP4yQACgkQVbJhu7ck
PpSm3g//WJHea428olgraKZcMWFBq4CpJJUYtaDq/Sxdy/VubY42Or3s90mKTFPw
xiu3/r/WQXnzR5QnwhsVsk7eQNz2oxR5Bpw8XvNBFhMvMrCc8T+RhUeytsCFSjCg
koW7Bub3TLhUnzPH/qHaXtK8inKk3G49fUi+iUFhj6YcMZFIKbiKX5B/SseswUwm
9hJeA2aqgflOQT2ucEKxNJ7VQoqdn7QE0dxWd/7wUPoirBvePa3NcYcp/+QJ+gfr
77N8Sb4hPhU63apnTbzkq72jLyng4h1LTnQMFvcfs1ktUPHWOKHnDxYgLAVEAMKR
nKpfDyEGaAXtO1s2outPHykBnNzQYFiz06vFMoLfXr986m2/5I6XSBIKhEC3XUbO
ZO2Kbys5u/T+O5j9KNlTKX2/9+XhCQwGZP+UXtz2KxTUQm1ZKKjJvNa7LLe6qm0c
ps3YV20jXp5bI7Nsw0MN6+Vu67UXHcr0reCwhI4A/oUrNAVG3DYqaxQAbpKDcIlk
FtVrmwAC3gOw2vjT6Z5T5CGD3jwLX1zN50G8GiSIMzYN7o0S8fU1AEdNpkfZAG8h
+CgCuSBwBY0wfDX1SKWczhVcodJ+E6hoPaXNhk4f31cvNFYuq0IUPKJ4WxNU3NJI
56TdrKzrS322Pb16CC3GX7MgSlTvv3LcbX3Akv2SOpeOxsyc3OI=
=Vrqy
-----END PGP SIGNATURE-----

--0TSu/2xtCuahNut6--

