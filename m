Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mKdz3-00037J-Cg
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2021 05:53:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52254)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1mKdyy-00034X-0E
 for grub-devel@gnu.org; Mon, 30 Aug 2021 05:53:36 -0400
Received: from smtp-out1.suse.de ([195.135.220.28]:40828)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1mKdyw-0005wo-A9
 for grub-devel@gnu.org; Mon, 30 Aug 2021 05:53:35 -0400
Received: from imap1.suse-dmz.suse.de (imap1.suse-dmz.suse.de [192.168.254.73])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id A1CC82210A;
 Mon, 30 Aug 2021 09:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1630317212; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=54t4SjK4UFsiKLd7Y0txd2RHZKWvnH3r2SukQ21hVjQ=;
 b=pSrqmSurLCWLQFVye5aPj5WNmR990rKwS6Eh9GVVwfw4hjiWts66gt8LXaueabOP0OR0gk
 RffyBM6716v12XCXYsY0JTW5EYFGDIoPS77HSfSR4bfBENyTj0svjC9plriQ1ExJAmOasB
 buFaBp5390ZJIbLvgEL26j6CiSPaLnw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1630317212;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=54t4SjK4UFsiKLd7Y0txd2RHZKWvnH3r2SukQ21hVjQ=;
 b=sInhS4cA7befeeysixJwuUEXqepHc6kafZTchlsRvB8TWRy0/M1VQdwCsrdXqiSjikbQyF
 ph7ss2N5Q9i39uDA==
Received: from imap1.suse-dmz.suse.de (imap1.suse-dmz.suse.de [192.168.254.73])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by imap1.suse-dmz.suse.de (Postfix) with ESMTPS id 7CD0013670;
 Mon, 30 Aug 2021 09:53:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([192.168.254.65])
 by imap1.suse-dmz.suse.de with ESMTPSA id GIrfHJyqLGENPQAAGKfGzw
 (envelope-from <pvorel@suse.cz>); Mon, 30 Aug 2021 09:53:32 +0000
From: Petr Vorel <pvorel@suse.cz>
To: grub-devel@gnu.org
Cc: Petr Vorel <pvorel@suse.cz>,
	Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v2 1/2] bootstrap: INSTALL: Require GNU patch
Date: Mon, 30 Aug 2021 11:53:16 +0200
Message-Id: <20210830095317.15290-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.33.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=195.135.220.28; envelope-from=pvorel@suse.cz;
 helo=smtp-out1.suse.de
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
X-List-Received-Date: Mon, 30 Aug 2021 09:53:36 -0000

bootstrap.conf uses patch, let's require it.

Better than multiple messages:
./bootstrap.conf: line 84: patch: command not found

Mention it also in INSTALL.

Signed-off-by: Petr Vorel <pvorel@suse.cz>
---
Changes v1->v2:
* mention patch in INSTALL

 INSTALL        | 1 +
 bootstrap.conf | 1 +
 2 files changed, 2 insertions(+)

diff --git a/INSTALL b/INSTALL
index 79a0af7d9..3270743b7 100644
--- a/INSTALL
+++ b/INSTALL
@@ -20,6 +20,7 @@ configuring the GRUB.
 * GNU binutils 2.9.1.0.23 or later
 * Flex 2.5.35 or later
 * pkg-config
+* GNU patch
 * Other standard GNU/Unix tools
 * a libc with large file support (e.g. glibc 2.1 or later)
 
diff --git a/bootstrap.conf b/bootstrap.conf
index 6b043fc35..0dd893c5c 100644
--- a/bootstrap.conf
+++ b/bootstrap.conf
@@ -70,6 +70,7 @@ autoconf   2.63
 automake   1.11
 gettext    0.18.3
 git        1.5.5
+patch      -
 tar        -
 "
 
-- 
2.33.0


