Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oiEQ3-0008RS-Js
	for mharc-grub-devel@gnu.org; Tue, 11 Oct 2022 08:31:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58154)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1oiEPl-0008Q1-PQ
 for grub-devel@gnu.org; Tue, 11 Oct 2022 08:31:20 -0400
Received: from szxga02-in.huawei.com ([45.249.212.188]:3824)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1oiEPi-0000vi-Ej
 for grub-devel@gnu.org; Tue, 11 Oct 2022 08:31:17 -0400
Received: from dggpeml500022.china.huawei.com (unknown [172.30.72.56])
 by szxga02-in.huawei.com (SkyGuard) with ESMTP id 4Mmw4t1mfYzVhpS
 for <grub-devel@gnu.org>; Tue, 11 Oct 2022 20:26:38 +0800 (CST)
Received: from dggpeml500002.china.huawei.com (7.185.36.158) by
 dggpeml500022.china.huawei.com (7.185.36.66) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.31; Tue, 11 Oct 2022 20:31:03 +0800
Received: from huawei.com (10.136.117.208) by dggpeml500002.china.huawei.com
 (7.185.36.158) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2375.31; Tue, 11 Oct
 2022 20:31:03 +0800
From: Qiumiao Zhang <zhangqiumiao1@huawei.com>
To: <grub-devel@gnu.org>
CC: <fengtao40@huawei.com>, <zhangqiumiao1@huawei.com>, <yanan@huawei.com>,
 <zhaowei23@huawei.com>
Subject: [PATCH] util/grub-mkfont: use valid conversion specifications in
 printf and fprintf
Date: Tue, 11 Oct 2022 20:31:02 +0800
Message-ID: <20221011123102.2096-1-zhangqiumiao1@huawei.com>
X-Mailer: git-send-email 2.28.0.windows.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Originating-IP: [10.136.117.208]
X-ClientProxiedBy: dggems701-chm.china.huawei.com (10.3.19.178) To
 dggpeml500002.china.huawei.com (7.185.36.158)
X-CFilter-Loop: Reflected
Received-SPF: pass client-ip=45.249.212.188;
 envelope-from=zhangqiumiao1@huawei.com; helo=szxga02-in.huawei.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 11 Oct 2022 12:31:28 -0000

For printf/fprintf functions, unsigned integers should use %u as the valid conversion specification instead of %d.

Signed-off-by: Qiumiao Zhang <zhangqiumiao1@huawei.com>
---
 util/grub-mkfont.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/util/grub-mkfont.c b/util/grub-mkfont.c
index 17eefe15d..7624d7808 100644
--- a/util/grub-mkfont.c
+++ b/util/grub-mkfont.c
@@ -483,7 +483,7 @@ subst (const struct gsub_substitution *sub, grub_uint32_t glyph,
   if (substtype == GSUB_SUBSTITUTION_DELTA)
     add_subst (glyph, glyph + grub_be_to_cpu16 (sub->delta), target);
   else if (*i >= grub_be_to_cpu16 (sub->count))
-    printf (_("Out of range substitution (%d, %d)\n"), *i,
+    printf (_("Out of range substitution (%d, %u)\n"), *i,
 	    grub_be_to_cpu16 (sub->count));
   else
     add_subst (glyph, grub_be_to_cpu16 (sub->repl[(*i)++]), target);
@@ -563,7 +563,7 @@ process_cursive (struct gsub_feature *feature,
 	  if (substtype != GSUB_SUBSTITUTION_MAP
 	      && substtype != GSUB_SUBSTITUTION_DELTA)
 	    {
-	      printf (_("Unsupported substitution specification: %d\n"),
+	      printf (_("Unsupported substitution specification: %u\n"),
 		      substtype);
 	      continue;
 	    }
@@ -610,7 +610,7 @@ process_cursive (struct gsub_feature *feature,
 	       This warning is thrown when another coverage specification
 	       is detected.  */
 	    fprintf (stderr,
-		     _("Unsupported coverage specification: %d\n"), covertype);
+		     _("Unsupported coverage specification: %u\n"), covertype);
 	}
     }
 }
-- 
2.28.0.windows.1


