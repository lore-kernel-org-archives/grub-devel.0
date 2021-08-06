Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mBtbn-0002MC-Su
	for mharc-grub-devel@gnu.org; Fri, 06 Aug 2021 02:45:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39394)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1mBtbm-0002LC-L7
 for grub-devel@gnu.org; Fri, 06 Aug 2021 02:45:30 -0400
Received: from smtp-out2.suse.de ([195.135.220.29]:36472)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1mBtbg-0000me-Hg
 for grub-devel@gnu.org; Fri, 06 Aug 2021 02:45:30 -0400
Received: from imap1.suse-dmz.suse.de (imap1.suse-dmz.suse.de [192.168.254.73])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 868761FEAA;
 Fri,  6 Aug 2021 06:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1628232321; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=IXjuA1cTzwvV8zP3lS6dAe4pAQ9AM3Y+sGczxTKEQ94=;
 b=idSzf2s8MlHhqR5uw3as0AutXl6m5G7NJgciaiewHkKtY8sT4vVdPgg+KNljdCd58tjcqi
 Oze4nG5dV/09pc9Wo1t151kXv450rdsBqwx97H7wOb34WWdvKc4IuhsaZStpcfjwRnFMwt
 /aeAObqlXvSJXmjLXOb1jR2a91pKALg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1628232321;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=IXjuA1cTzwvV8zP3lS6dAe4pAQ9AM3Y+sGczxTKEQ94=;
 b=RQmm61Y5PsoEcjGGbszPcTfahJ0e9Z33DYLaSm+aqVGmJwS8znCpBhLOI1q0w2Xs/Gte1h
 KwDnCUFh+MuTrTAg==
Received: from imap1.suse-dmz.suse.de (imap1.suse-dmz.suse.de [192.168.254.73])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by imap1.suse-dmz.suse.de (Postfix) with ESMTPS id 3FA82136D9;
 Fri,  6 Aug 2021 06:45:21 +0000 (UTC)
Received: from dovecot-director2.suse.de ([192.168.254.65])
 by imap1.suse-dmz.suse.de with ESMTPSA id ibeQDYHaDGFACAAAGKfGzw
 (envelope-from <pvorel@suse.cz>); Fri, 06 Aug 2021 06:45:21 +0000
From: Petr Vorel <pvorel@suse.cz>
To: grub-devel@gnu.org
Cc: Petr Vorel <pvorel@suse.cz>,
	Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 1/2] bootstrap: Require patch
Date: Fri,  6 Aug 2021 08:45:07 +0200
Message-Id: <20210806064508.4489-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.32.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=195.135.220.29; envelope-from=pvorel@suse.cz;
 helo=smtp-out2.suse.de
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
X-List-Received-Date: Fri, 06 Aug 2021 06:45:30 -0000

bootstrap.conf uses patch, let's require it.

Better than multiple messages:
./bootstrap.conf: line 84: patch: command not found

Signed-off-by: Petr Vorel <pvorel@suse.cz>
---
 bootstrap.conf | 1 +
 1 file changed, 1 insertion(+)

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
2.32.0


