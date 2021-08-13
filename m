Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mEWbW-0004Ym-TP
	for mharc-grub-devel@gnu.org; Fri, 13 Aug 2021 08:48:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41092)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mEWbU-0004YN-EC
 for grub-devel@gnu.org; Fri, 13 Aug 2021 08:48:04 -0400
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121]:50640)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mEWbS-0007SU-Cb
 for grub-devel@gnu.org; Fri, 13 Aug 2021 08:48:04 -0400
Received: from workstation5.fritz.box
 (ip-88-152-144-157.hsi03.unitymediagroup.de [88.152.144.157])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id AF46B3F102; 
 Fri, 13 Aug 2021 12:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1628858878;
 bh=01aAGLgKrbbKqGNoevGitZ2VeOV6TYEuQmDp5LcyBIA=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version:Content-Type;
 b=g/IHQbSFrTqI6GuhWeT+9vpKZH4X2Y0u0Xe8HQJAq0SSEVAfqIW9nD3rvPT0SwhtW
 TeXJQbkKhU5PELli82BRfw0VMHhKqD/p3WbIa7S3sFhof7u5UPvicVOok9GZhrnC6x
 s1EG1kRXuiyoaq75CxiXsFeRTaX5WNoh1fKQ7hnV9IVnsMZGTAQHklhgXYia2xWg/t
 BSXBx2FQXMSY+oWwG4+MUWMVXGKrX6lHhn5vDL26rhdIctt8oscwzCVEit6Jf9nGIj
 8L8sKmTFOoGhBH/pDfE1r6NeoJnamPl4T5Ss2kUXfka347rECDE8tjfdj2p++IRfJ6
 tD3DZP0waeOHQ==
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel <grub-devel@gnu.org>,
 "heinrich . schuchardt" <xypron.glpk@gmx.de>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] libgcrypt: avoid -Wsign-compare in rijndael do_setkey
Date: Fri, 13 Aug 2021 14:47:45 +0200
Message-Id: <20210813124745.267013-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 13 Aug 2021 12:48:04 -0000

Avoid a warning

lib/libgcrypt-grub/cipher/rijndael.c:352:21: warning:
comparison of integer expressions of different signedness:
‘int’ and ‘unsigned int’ [-Wsign-compare]
  352 |       for (i = 0; i < keylen; i++)
      |

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 grub-core/lib/libgcrypt/cipher/rijndael.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/grub-core/lib/libgcrypt/cipher/rijndael.c b/grub-core/lib/libgcrypt/cipher/rijndael.c
index 9d884c9d3..acb6ca66e 100644
--- a/grub-core/lib/libgcrypt/cipher/rijndael.c
+++ b/grub-core/lib/libgcrypt/cipher/rijndael.c
@@ -181,7 +181,8 @@ do_setkey (RIJNDAEL_context *ctx, const byte *key, const unsigned keylen)
   static int initialized = 0;
   static const char *selftest_failed=0;
   int rounds;
-  int i,j, r, t, rconpointer = 0;
+  unsigned i;
+  int j, r, t, rconpointer = 0;
   int KC;
   union
   {
-- 
2.30.2


