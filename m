Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1izi7l-0005ja-75
	for mharc-grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54406)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1izi7d-0005W1-6E
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1izi7b-00019g-OH
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:13 -0500
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:35065)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1izi7b-00016y-El
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:11 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id 38ABB22148;
 Thu,  6 Feb 2020 09:27:11 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Thu, 06 Feb 2020 09:27:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=uc74BpxjTEAep
 w/EALYQMKgXRcZkUTwtRZbjp54DX2A=; b=eK+DaedaKVT5alEPVUbqpduZoxLMA
 t8z1bFpgw8m1DubNWwzQXUOBBfWs6kJGQXaXU6V9I0kXwK+Pufu850p34BlMPduX
 zC2Vll2fF9Mt4DxfbLqaUnz74SaHV4rfTI/MLhicDIYjfHpvd65UBB9ZfCqvGYLJ
 kjNW68/lZSRiln65n7EzsLV9FaHz31OOL8Rj2F5ZYGwdpl3yp56eHYQvrmu3yiyH
 HT81h+MrHAlclF8uPhNDtwc6OdBd+8cxL6+rkZB02R1rQf2oZ9TjGlSxMMjnTejt
 Lp2ZRze75LU7f6oJfDd1R2VQDXZEJYGhd85uIyBgqkAxx/K59tstInOAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=uc74BpxjTEAepw/EALYQMKgXRcZkUTwtRZbjp54DX2A=; b=vlbyLM9v
 tfJLRcYEyfPxe9UIGX4IufOSe+ms3YKuOknWiOltvw5VIMDpnDbRwCxyNcrJAMlt
 y5y0ePrFZoz5WRVqXPZ8FoDaZBaE29ZRqjtyca2ljQgixR2aEWskY2lKZdB6+k67
 VtRAfnYKT/a3TssO8VjfIgapTzh3Akp0LOrkekp5b6BE8USr77R0Zsg+lyTOpl2f
 iiGSebYd4JNklmqRjkFSKIBkf62dc5Wq4NntYSfAZi3RYpuOTVXjT2VwbqHwVKsD
 nWAiKijf3RuG7xw85tPqCN0bNUcTLxtKWTE4o5AuHITGr6Nht1ONnezPB7k7iS6y
 smm8gOIVT4q79w==
X-ME-Sender: <xms:PyI8XhCLFwxjVXcOhu86XH2NZzCSTkkgORBFYszNMnUGwgmdkHfTOQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrheefgdeigecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpefhvffufffkofgjfhgggfestdekredtredttdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeejjedrudekfe
 drudekfedruddvnecuvehluhhsthgvrhfuihiivgepfeenucfrrghrrghmpehmrghilhhf
 rhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:PyI8XiK2fvvJREel8WoWA0Hj5NvFOBIEc3a4ZV03krKWqdB8DAT8iw>
 <xmx:PyI8XhjeQonzGc6DOL_otqDep6sUMnrE0JcSWmBgmL1A0n_VffLnNg>
 <xmx:PyI8XuttkYVjLrEtx9k_QjuLyS5rSfd21Vngv3ZDazas4uanhXSJ3g>
 <xmx:PyI8XnjMLA7pZk8LSRagiAzcJdqX6Wzka3_z1er9H3QyMwvp79AudQ>
Received: from vm-mail (x4db7b70c.dyn.telefonica.de [77.183.183.12])
 by mail.messagingengine.com (Postfix) with ESMTPA id B36FE3060A08;
 Thu,  6 Feb 2020 09:27:10 -0500 (EST)
Received: from localhost (<unknown> [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 28522cfd
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 6 Feb 2020 14:27:09 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 5/5] disk: luks2: Support key derival via Argon2
Date: Thu,  6 Feb 2020 15:27:33 +0100
Message-Id: <ec438962738165d78f2a4ef5cd0cfc3112ae605e.1580998938.git.ps@pks.im>
X-Mailer: git-send-email 2.25.0
In-Reply-To: <cover.1580998938.git.ps@pks.im>
References: <cover.1580998938.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.25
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
X-List-Received-Date: Thu, 06 Feb 2020 14:27:15 -0000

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
 Makefile.util.def           |  4 +++-
 grub-core/Makefile.core.def |  2 +-
 grub-core/disk/luks2.c      | 14 ++++++++++++--
 3 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/Makefile.util.def b/Makefile.util.def
index 94336392b..e0c98aa1c 100644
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
@@ -36,6 +36,8 @@ library = {
   common = grub-core/kern/misc.c;
   common = grub-core/kern/partition.c;
   common = grub-core/lib/crypto.c;
+  common = grub-core/lib/argon2/argon2.c;
+  common = grub-core/lib/argon2/blake2/blake2b.c;
   common = grub-core/lib/json/json.c;
   common = grub-core/disk/luks.c;
   common = grub-core/disk/luks2.c;
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index b9e7a4171..914325369 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1202,7 +1202,7 @@ module = {
   common = disk/luks2.c;
   common = lib/gnulib/base64.c;
   cflags = '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
-  cppflags = '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I$(srcdir)/lib/json';
+  cppflags = '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I$(srcdir)/lib/json -I$(srcdir)/lib/argon2';
 };
 
 module = {
diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 767631198..9c5b416c4 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -27,6 +27,7 @@
 #include <grub/partition.h>
 #include <grub/i18n.h>
 
+#include <argon2.h>
 #include <base64.h>
 #include <json.h>
 
@@ -435,8 +436,17 @@ luks2_decrypt_key (grub_uint8_t *out_key,
     {
       case LUKS2_KDF_TYPE_ARGON2I:
       case LUKS2_KDF_TYPE_ARGON2ID:
-	ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "Argon2 not supported");
-	goto err;
+	ret = grub_crypto_argon2 (passphrase, passphraselen, salt, saltlen,
+				  k->kdf.u.argon2.time, k->kdf.u.argon2.memory, k->kdf.u.argon2.cpus,
+				  k->kdf.type == LUKS2_KDF_TYPE_ARGON2I ? GRUB_ARGON2_I : GRUB_ARGON2_ID,
+				  GRUB_ARGON2_VERSION_NUMBER,
+				  area_key, k->area.key_size);
+        if (ret)
+	  {
+	    grub_dprintf ("luks2", "Argon2 failed: %s\n", grub_errmsg);
+	    goto err;
+	  }
+        break;
       case LUKS2_KDF_TYPE_PBKDF2:
 	hash = grub_crypto_lookup_md_by_name (k->kdf.u.pbkdf2.hash);
 	if (!hash)
-- 
2.25.0


