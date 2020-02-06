Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1izi7h-0005ah-1V
	for mharc-grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54331)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1izi7Z-0005SN-Ny
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1izi7X-0000ng-Gf
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:09 -0500
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:37847)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1izi7X-0000bw-BX
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:07 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id B105722148;
 Thu,  6 Feb 2020 09:27:05 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Thu, 06 Feb 2020 09:27:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=3lbIpPg35fwg3
 MrX6STKA5k78VhfQII3IWDjQZbAc6w=; b=KHzA3i2Q9xTd3YrNsEU/FBGn06Ykh
 HeEfoFuHVZ2INfrAsrO5ARMj5etOM9UWVfBPXUFJqkHfYYO5htE8H1vEC3qwMOWV
 UK1MGdRZkREjEvZ7D5R9Oq/BDy2FGerhCPevxuRqM0coD8qBi8aYjH07lN/pBSpA
 8uAN+8HAb6OtpWse662iRgTFqg5qE94LzpkHBAj/3k1vYaqNBCsQ6TA9e7cn4bhe
 zpfYGb7Xwhjc66gwQ27JqanfNJIwOqnkc44h6eGShEWpiw1sZFvKWyKEUZ7qv4TH
 UmIM/pdhr5Pj27x9fNmbaxyAk0E41JCt8HZvlRDWKbcRvaaf/hW3QmXbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=3lbIpPg35fwg3MrX6STKA5k78VhfQII3IWDjQZbAc6w=; b=HaDj95wx
 cYjKV+Nb3b1yvsRJ3H8XCLmEvS9W+G5yAZLuEqS2bncLFTcGy0OgcDAu/bWEQGUb
 xXXVwlx1Mq88/fiEAzhlf3GECLFkgHbwKrN/qusdAotJbowgUvfvKY3fzimhArvZ
 w1YWLtYMRbHTHgNg+6v8GWhI3Pk1A8859vhbGPBBVH6Zo/UVCex40bRdHn6D+/79
 cavIH4QcbmS9K5+NJUJo04vHXcxXE7NsABX5Y1NUlGVw79Zt2fop4EZBcCyWrOC1
 tXuR1mRPCQEyx22UYTlfC3cpsKvCl+SRz75D1L1V0oe695GSV9vCU6pcmcAxos2m
 szuP9toevXjJHw==
X-ME-Sender: <xms:OSI8XnVQKei2cyBqSyGQZbvn7MouHpjv3JeO48tfgVJ9U3V6EBl3Kg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrheefgdeigecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpefhvffufffkofgjfhgggfestdekredtredttdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeejjedrudekfe
 drudekfedruddvnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhf
 rhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:OSI8XkhW_uFokg0TgaghVR6_s8r8QSx7DthMerPKQS96zy9umXOWcw>
 <xmx:OSI8XuKvKLp06vX3ZP7xzNG66NePflR4smB7-jfxguvPkSke_qv6hQ>
 <xmx:OSI8XtC09ZssC87aRYi56PhcMgA_EW5VnCIT7w6ZQwVaZyIAyWaubA>
 <xmx:OSI8XsnknM7_cjBp_b0nv21MrjIQyd4gD2yWcUI6x8jbk9POoBD7PA>
Received: from vm-mail (x4db7b70c.dyn.telefonica.de [77.183.183.12])
 by mail.messagingengine.com (Postfix) with ESMTPA id 4C8063060986;
 Thu,  6 Feb 2020 09:27:05 -0500 (EST)
Received: from localhost (<unknown> [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 33bffcc5
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 6 Feb 2020 14:27:01 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 4/5] disk: luks2: Discern Argon2i and Argon2id
Date: Thu,  6 Feb 2020 15:27:32 +0100
Message-Id: <390728cea99ad5202e956c679f5fcf5f6dcebbf2.1580998938.git.ps@pks.im>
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
X-List-Received-Date: Thu, 06 Feb 2020 14:27:11 -0000

While GRUB is already able to parse both Argon2i and Argon2id parameters
from the LUKS2 header, it doesn't discern both types. This commit
introduces a new KDF type for Argon2id and sets up the parsed KDF's type
accordingly.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 65c4f0aac..767631198 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -40,6 +40,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
 enum grub_luks2_kdf_type
 {
   LUKS2_KDF_TYPE_ARGON2I,
+  LUKS2_KDF_TYPE_ARGON2ID,
   LUKS2_KDF_TYPE_PBKDF2
 };
 typedef enum grub_luks2_kdf_type grub_luks2_kdf_type_t;
@@ -90,7 +91,7 @@ struct grub_luks2_keyslot
 	grub_int64_t time;
 	grub_int64_t memory;
 	grub_int64_t cpus;
-      } argon2i;
+      } argon2;
       struct
       {
 	const char   *hash;
@@ -158,10 +159,11 @@ luks2_parse_keyslot (grub_luks2_keyslot_t *out, const grub_json_t *keyslot)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing or invalid KDF");
   else if (!grub_strcmp (type, "argon2i") || !grub_strcmp (type, "argon2id"))
     {
-      out->kdf.type = LUKS2_KDF_TYPE_ARGON2I;
-      if (grub_json_getint64 (&out->kdf.u.argon2i.time, &kdf, "time") ||
-	  grub_json_getint64 (&out->kdf.u.argon2i.memory, &kdf, "memory") ||
-	  grub_json_getint64 (&out->kdf.u.argon2i.cpus, &kdf, "cpus"))
+      out->kdf.type = !grub_strcmp (type, "argon2i")
+		      ? LUKS2_KDF_TYPE_ARGON2I : LUKS2_KDF_TYPE_ARGON2ID;
+      if (grub_json_getint64 (&out->kdf.u.argon2.time, &kdf, "time") ||
+	  grub_json_getint64 (&out->kdf.u.argon2.memory, &kdf, "memory") ||
+	  grub_json_getint64 (&out->kdf.u.argon2.cpus, &kdf, "cpus"))
 	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing Argon2i parameters");
     }
   else if (!grub_strcmp (type, "pbkdf2"))
@@ -432,6 +434,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
   switch (k->kdf.type)
     {
       case LUKS2_KDF_TYPE_ARGON2I:
+      case LUKS2_KDF_TYPE_ARGON2ID:
 	ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "Argon2 not supported");
 	goto err;
       case LUKS2_KDF_TYPE_PBKDF2:
-- 
2.25.0


