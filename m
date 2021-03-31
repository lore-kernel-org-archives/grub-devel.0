Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lRey1-0004bn-1D
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2021 13:49:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37110)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@altlinux.ru>) id 1lRdIV-0000mE-Qu
 for grub-devel@gnu.org; Wed, 31 Mar 2021 12:02:23 -0400
Received: from air.basealt.ru ([194.107.17.39]:48098)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@altlinux.ru>) id 1lRdIT-0002kr-CU
 for grub-devel@gnu.org; Wed, 31 Mar 2021 12:02:23 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id D841A589822; Wed, 31 Mar 2021 15:52:11 +0000 (UTC)
Received: from ideapad5.malta.altlinux.ru (obninsk.basealt.ru [217.15.195.17])
 by air.basealt.ru (Postfix) with ESMTPSA id 02EA258941A;
 Wed, 31 Mar 2021 15:52:10 +0000 (UTC)
From: egori@altlinux.ru
To: grub-devel@gnu.org
Cc: Egor Ignatov <egori@altlinux.org>
Subject: [PATCH] password: Fix backspace in username prompt
Date: Wed, 31 Mar 2021 18:52:09 +0300
Message-Id: <20210331155209.51481-1-egori@altlinux.ru>
X-Mailer: git-send-email 2.25.4
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=194.107.17.39; envelope-from=egori@altlinux.ru;
 helo=air.basealt.ru
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 31 Mar 2021 13:49:19 -0400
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
X-List-Received-Date: Wed, 31 Mar 2021 16:02:24 -0000

From: Egor Ignatov <egori@altlinux.org>

Allow control characters in the bidi visual.
Resolves: #60114

Signed-off-by: Egor Ignatov <egori@altlinux.org>
---
 grub/grub-core/normal/charset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub/grub-core/normal/charset.c b/grub/grub-core/normal/charset.c
index b0ab47d73..30e819bdf 100644
--- a/grub/grub-core/normal/charset.c
+++ b/grub/grub-core/normal/charset.c
@@ -925,6 +925,7 @@ grub_bidi_line_logical_to_visual (const grub_uint32_t *logical,
 	    pop_stack ();
 	    break;
 	  case GRUB_BIDI_TYPE_BN:
+	    visual_len++;
 	    break;
 	  case GRUB_BIDI_TYPE_R:
 	  case GRUB_BIDI_TYPE_AL:
-- 
2.25.4


