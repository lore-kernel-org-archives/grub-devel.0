Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j4q8A-0002Cv-Kv
	for mharc-grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45815)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1j4q86-000287-51
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1j4q80-0007IA-So
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:54 -0500
Received: from wout3-smtp.messagingengine.com ([64.147.123.19]:34925)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1j4q7z-0007HY-54
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:47 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id D8DB35D3;
 Thu, 20 Feb 2020 13:00:45 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Thu, 20 Feb 2020 13:00:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=ZeyApsgCI8/kM
 LESGBZ5S3rm5QUpP3xFBeSH+G57hYQ=; b=lENH6toCljUcP0E/WxUmF5xgp+Aes
 bJn+IwvoDErvOODiz5OaS+UG1ZaLw2UE17VMJGJb85um2xkcTuF+ZK4rY/KtW2sg
 3B6y6KxrJG+SmpqaPu6hNDThQfIcK6eX9KnwAwVuAMoCYUFRqRK+tGR074XQfdzw
 DJgEfkqHIxpUCQ7dm179HnceFKo0em8r4ZDzATHdOORVpKXXQhDtLUgcsFX+Pi3A
 DXqxqHMw+e/XvzhyW3AJgLXZTxFZuHezc3blj/ydAYgMKmbq1I1wAfvfPWyoBnku
 x83mV60NPhmUBdLxO2LH8J/sZHHF+vM+mHP3gtslrQZ6BAg57M1d3Zspg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=ZeyApsgCI8/kMLESGBZ5S3rm5QUpP3xFBeSH+G57hYQ=; b=w714gS9r
 deG51bLoljyY3QFpSrWPo58zEve01nPqkketP7BSXEv6eLeL2FPiy30WNN/mEanX
 s3aD/1Uo/BGIRWMB3QpYbRWhjzsUBy1w055ScTaTpSWtDHT+dhgu81OS2bXHM71+
 Ew/MNIlFiLln1bate6rViWgDZBWS57ej8xnYPBB6PZMK0lG8x0ybdtY/DqNV9SeJ
 DCGEnqGFYjqnTIOCziXjOFysbzBRjjGEVwoLTGl7CtilzZKEZs9sdM80h1xQnYPP
 VyGpjyrbVCHmiN8NBgXtDadbVwIjZ7lE4nlDOLc0Ggn1H/O5RXZF9IDsYGftomKQ
 d/mOfM4vzMUBkg==
X-ME-Sender: <xms:TclOXgNUQ-PIeICe9sY3gPrHmzWiWyCHui7mS76Ou-cudMAzXY3DQw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrkedvgddutdelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeekrdehhe
 drvddvrddujeenucevlhhushhtvghrufhiiigvpeehnecurfgrrhgrmhepmhgrihhlfhhr
 ohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:TclOXhc3GpHkpixqBx6HqBWt9o2RHAo35PWh2azrcQrRbwrgz3f2-Q>
 <xmx:TclOXlGi4pIjSykZ3VD0zioCv9o12kup8U8OY9zQ4OHKM-otofai5A>
 <xmx:TclOXlt5iCFophsrZA6v7GIDAexfoEIzA8RlFKwvHOlWCjMzWKxuiQ>
 <xmx:TclOXrFT4xWsr09jT37YqOIlcJlERrlFA4EtMTVkhTN7yydXRz-HJg>
Received: from vm-mail (x4e371611.dyn.telefonica.de [78.55.22.17])
 by mail.messagingengine.com (Postfix) with ESMTPA id 5E86E3280060;
 Thu, 20 Feb 2020 13:00:44 -0500 (EST)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 04e66028
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 20 Feb 2020 18:00:42 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 gmazyland@gmail.com, leif@nuviainc.com, agraf@csgraf.de, pjones@redhat.com,
 mjg59@google.com, phcoder@gmail.com
Subject: [PATCH v2 6/6] luks2: Support key derival via Argon2
Date: Thu, 20 Feb 2020 19:00:54 +0100
Message-Id: <70a354e0be36e6d4032b756f15a65dc0ecac6757.1582221462.git.ps@pks.im>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1582221462.git.ps@pks.im>
References: <cover.1580998938.git.ps@pks.im> <cover.1582221462.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.19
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
X-List-Received-Date: Thu, 20 Feb 2020 18:00:56 -0000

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
index 94336392b..a50effce4 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -3,7 +3,7 @@ AutoGen definitions Makefile.tpl;
 library = {
   name = libgrubkern.a;
   cflags = '$(CFLAGS_GNULIB)';
-  cppflags = '$(CPPFLAGS_GNULIB) -I$(srcdir)/grub-core/lib/json';
+  cppflags = '$(CPPFLAGS_GNULIB) -I$(srcdir)/grub-core/lib/json -I$(srcdir)/grub-core/lib/argon2';
 
   common = util/misc.c;
   common = grub-core/kern/command.c;
@@ -36,6 +36,10 @@ library = {
   common = grub-core/kern/misc.c;
   common = grub-core/kern/partition.c;
   common = grub-core/lib/crypto.c;
+  common = grub-core/lib/argon2/argon2.c;
+  common = grub-core/lib/argon2/core.c;
+  common = grub-core/lib/argon2/ref.c;
+  common = grub-core/lib/argon2/blake2/blake2b.c;
   common = grub-core/lib/json/json.c;
   common = grub-core/disk/luks.c;
   common = grub-core/disk/luks2.c;
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 7e96cb1ce..7ffd26528 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1204,7 +1204,7 @@ module = {
   common = disk/luks2.c;
   common = lib/gnulib/base64.c;
   cflags = '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
-  cppflags = '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I$(srcdir)/lib/json';
+  cppflags = '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I$(srcdir)/lib/json -I$(srcdir)/lib/argon2';
 };
 
 module = {
diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 767631198..3c79f14aa 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -27,6 +27,7 @@
 #include <grub/partition.h>
 #include <grub/i18n.h>
 
+#include <argon2.h>
 #include <base64.h>
 #include <json.h>
 
@@ -435,8 +436,16 @@ luks2_decrypt_key (grub_uint8_t *out_key,
     {
       case LUKS2_KDF_TYPE_ARGON2I:
       case LUKS2_KDF_TYPE_ARGON2ID:
-	ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "Argon2 not supported");
-	goto err;
+	ret = argon2_hash (k->kdf.u.argon2.time, k->kdf.u.argon2.memory, k->kdf.u.argon2.cpus,
+			   passphrase, passphraselen, salt, saltlen, area_key, k->area.key_size,
+			   k->kdf.type == LUKS2_KDF_TYPE_ARGON2I ? Argon2_i : Argon2_id,
+			   ARGON2_VERSION_NUMBER);
+        if (ret)
+	  {
+	    grub_dprintf ("luks2", "Argon2 failed: %s\n", argon2_error_message (ret));
+	    goto err;
+	  }
+        break;
       case LUKS2_KDF_TYPE_PBKDF2:
 	hash = grub_crypto_lookup_md_by_name (k->kdf.u.pbkdf2.hash);
 	if (!hash)
-- 
2.25.1


