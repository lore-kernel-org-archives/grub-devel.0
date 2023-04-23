Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pqZum-0001dK-Ix
	for mharc-grub-devel@gnu.org; Sun, 23 Apr 2023 09:38:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <riku.viitanen@protonmail.com>)
 id 1pqWVc-0001Rb-2q
 for grub-devel@gnu.org; Sun, 23 Apr 2023 05:59:52 -0400
Received: from mail-40138.protonmail.ch ([185.70.40.138])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <riku.viitanen@protonmail.com>)
 id 1pqWVZ-0008LH-Fw
 for grub-devel@gnu.org; Sun, 23 Apr 2023 05:59:51 -0400
Date: Sun, 23 Apr 2023 09:59:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1682243985; x=1682503185;
 bh=A1BxjS5OkJLYd2zYWeOJwW9OKmUNHzR4m9DijODsgsc=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=cLg3rnwTkrjuH/0IpujxWEEXoeHEpCNkf2y9hJlm8Qp4Wg/tHJb4wEY7+h6sZgjXm
 2nu/WohDTaRcTV74dN9AiqRR5SdRewchteQrRnk9nOK3EWLyF2Dey9JqSn6viMNaXN
 8inlMUo1ubEZ7n9Ug5hAV43ynD4QJr9IHCqlrZDEgDw34wYaPdsqe5+CttGdf3aSTg
 0CeyRCAYjfRI9O3Gi44POav3uaphwMcwx8KbxQWTeGId8vkMsVuVN3ySUjYsjoEiPa
 Ayb1PRjRAtPFaVwycinKlskFiuhV/rLk8SwzdmvEjKEjSrHB8WRYD9uyu7ae1h+S62
 bVJan8vsXz6Jw==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Riku Viitanen <riku.viitanen@protonmail.com>
Subject: [PATCH] at_keyboard.c: add timeout to fix hang on hp elitebooks
Message-ID: <1hKFRqQO-qcal79uSN_p8A2NPRFBX2uzL79Y9suL8wIK6t-0lGCVsBfND7DCarxzD3_RR3GzlNXIalnDK_Qf0-gNvgb_-Xh_oCI867XyV2s=@protonmail.com>
Feedback-ID: 17651516:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.138;
 envelope-from=riku.viitanen@protonmail.com; helo=mail-40138.protonmail.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 23 Apr 2023 09:38:03 -0400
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
X-List-Received-Date: Sun, 23 Apr 2023 09:59:52 -0000

This fixes GRUB on Coreboot on HP EliteBooks by implementing
a 200ms timeout. GRUB used to hang. See: https://ticket.coreboot.org/issues=
/141
---
 grub-core/term/at_keyboard.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/grub-core/term/at_keyboard.c b/grub-core/term/at_keyboard.c
index 597111077..28d1d0a77 100644
--- a/grub-core/term/at_keyboard.c
+++ b/grub-core/term/at_keyboard.c
@@ -42,7 +42,16 @@ keyboard_controller_wait_until_ready (void)
 {
   /* 50 us would be enough but our current time resolution is 1ms.  */
   grub_millisleep (1);
-  while (! KEYBOARD_COMMAND_ISREADY (grub_inb (KEYBOARD_REG_STATUS)));
+
+  unsigned i =3D 200;
+  while (! KEYBOARD_COMMAND_ISREADY (grub_inb (KEYBOARD_REG_STATUS))) {
+    grub_millisleep (1);
+
+    /* Timeout */
+    if (! i--) {
+      break;
+    }
+  }
 }
=20
 static grub_uint8_t
--=20
2.40.0

