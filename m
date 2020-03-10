Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jBk51-0004zU-44
	for mharc-grub-devel@gnu.org; Tue, 10 Mar 2020 14:58:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55396)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jBk4y-0004xd-CH
 for grub-devel@gnu.org; Tue, 10 Mar 2020 14:58:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jBk4x-0006SY-9w
 for grub-devel@gnu.org; Tue, 10 Mar 2020 14:58:12 -0400
Received: from out3-smtp.messagingengine.com ([66.111.4.27]:51261)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jBk4x-0006Pl-5Y
 for grub-devel@gnu.org; Tue, 10 Mar 2020 14:58:11 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id EA8A021F40;
 Tue, 10 Mar 2020 14:58:10 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Tue, 10 Mar 2020 14:58:10 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=DZwEQanSirLBb
 BI3vdHWWtATIUwYE+jbA5pH60tSlPw=; b=AeOudTuePVylJKjG5oIh/CaEkh50G
 AzKCK6+DEpuIebj+kV91F3YL/+4GzEB71kDW8mND/Vtj4VEp689f9F0JHq0mdwQi
 6RGQ25eqtTgQlTsfhkW7cjhoKJQlmI0BuKoKktjoMvTWIYyf/Bjj9NBFUeDa2xQ0
 TXTSqT1rYVwOHvEbSZrM0PWuWLh6v0vCJv5sWq6w2Oh3JdVvlyZFhltvbqFCRM1s
 qGWpJRc6VRw30I0ecvBVAoIAmKsynN1/XvdMgTduyptun5Q8u3mZIj7+e49GE86n
 R/rmmJJ2XpkC/zmC/NnFa8dIBUpBq1/on52c1EIRoRFI6TeC6wuKOb7Ow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=DZwEQanSirLBbBI3vdHWWtATIUwYE+jbA5pH60tSlPw=; b=XauWAzO9
 8UIezm3tYXNzwx5qpXbhHuY+ifqOUX0yPA4QrjsrahuwWP2Q2G2y+YeQAZbP/lVG
 thxFsA5D2R3MGL8jzIY5O1xmE4KyosOJuVkyGgbPPTgypGjPzsWGO9OEUXbcADNB
 Y3juqMKTdEQ3iLzamLMYN2jglF67IvTcl8aB44BhUwo5bR8MsT/IVg4W7YvbHbYX
 Zwop8+CXSyy/DcUbErazvym31M5iAS0xVNVyDFjl96SYGU95vOgadniPWe2m3U9h
 fuXzEmSpquU17XT2hJ9hXQgFJR98TmcKy66c9QCH3k6GpTFFsQOeCRuWZbkRhTa8
 UQda8vI5OPNBmA==
X-ME-Sender: <xms:QuNnXm0JwSNHUG2JIJaW3Rs6bB7gSIBBpkoFSf54mAxhxVxiurcJZQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedruddvtddgudduudcutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpefhvffufffkofgjfhgggfestdekredtredttdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeekledrud
 dvrddvheegrddvheenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhl
 fhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:QuNnXhRE7axxcx2xZ7CLLwR4yrWX3xZIeZZLql9hm0qzG9jJBL5vtg>
 <xmx:QuNnXmMG6eUkN1kMgtsM5PvvQK893fVRZfK-Th9gQR02zhammHycNA>
 <xmx:QuNnXljQKU1mZrfZVUwpDFsxDqfGB7U1jtM8ldAn7Ky4xO6rmDjN5Q>
 <xmx:QuNnXjbn84v0zZYfQ4A3q4kuLyP6aHABysJET65_JFf7WmRjEXCX2w>
Received: from vm-mail (x590cfe19.dyn.telefonica.de [89.12.254.25])
 by mail.messagingengine.com (Postfix) with ESMTPA id 8F14E3061363;
 Tue, 10 Mar 2020 14:58:09 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail (OpenSMTPD) with ESMTPSA id da06aaf5
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Tue, 10 Mar 2020 18:58:04 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Leif Lindholm <leif@nuviainc.com>, agraf@csgraf.de, pjones@redhat.com,
 mjg59@google.com, phcoder@gmail.com, Milan Broz <gmazyland@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 4/5] luks2: Discern Argon2i and Argon2id
Date: Tue, 10 Mar 2020 19:58:31 +0100
Message-Id: <61bc6c0e5156f1699020a7802d7320a47440b4e1.1583866610.git.ps@pks.im>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1583866610.git.ps@pks.im>
References: <cover.1583866610.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.27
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
X-List-Received-Date: Tue, 10 Mar 2020 18:58:13 -0000

While GRUB is already able to parse both Argon2i and Argon2id parameters
from the LUKS2 header, it doesn't discern both types. This commit
introduces a new KDF type for Argon2id and sets up the parsed KDF's type
accordingly.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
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
2.25.1


