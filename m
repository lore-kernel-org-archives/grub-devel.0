Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oQsqm-0003sr-W5
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2022 12:03:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56042)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iluceno@suse.de>) id 1oQsqd-0003ng-0t
 for grub-devel@gnu.org; Wed, 24 Aug 2022 12:03:24 -0400
Received: from smtp-out2.suse.de ([2001:67c:2178:6::1d]:58620)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iluceno@suse.de>) id 1oQsqa-00044D-Cc
 for grub-devel@gnu.org; Wed, 24 Aug 2022 12:03:17 -0400
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id ECC60208FA;
 Wed, 24 Aug 2022 16:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1661356993; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=L+46rNXICZj8jPMBxUm/VYJNyzIpoeuEuRTwhJqcJ9s=;
 b=RP2xWPurpm+HhROhyXER2Q+uJ8Qsz+FOp5x++buwMmfp/TroaTta/OHzc1HSjTezlyauEN
 1y8BfP4M1XIL84QtvKUSUnHoU2oG7DgtHcdPbih7qZIzPi0oePHTQB5nA3hwU4wkRo04t0
 Pu8SMdTIWOtaBZ5n99Lco4dpUoxx13Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1661356993;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=L+46rNXICZj8jPMBxUm/VYJNyzIpoeuEuRTwhJqcJ9s=;
 b=7tiOiJzfKluzo6wWkgLXmlXpxttBQ9SSMYRwqclSqXJ6sp3nIW5bkJBKyYvGt9U1ndgsut
 7e4mg7D17mXMIVCg==
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by imap2.suse-dmz.suse.de (Postfix) with ESMTPS id C5BD513780;
 Wed, 24 Aug 2022 16:03:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([192.168.254.65])
 by imap2.suse-dmz.suse.de with ESMTPSA id J6cJLsFLBmO+LQAAMHmgww
 (envelope-from <iluceno@suse.de>); Wed, 24 Aug 2022 16:03:13 +0000
From: Ismael Luceno <iluceno@suse.de>
To: grub-devel@gnu.org
Cc: Ismael Luceno <iluceno@suse.de>
Subject: [PATCH 0/2] Fix installation issues on ppc64le
Date: Wed, 24 Aug 2022 18:03:09 +0200
Message-Id: <20220824160311.21160-1-iluceno@suse.de>
X-Mailer: git-send-email 2.37.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2001:67c:2178:6::1d; envelope-from=iluceno@suse.de;
 helo=smtp-out2.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 24 Aug 2022 16:03:24 -0000

When the /dev/nvram device is unavailable, the installation fails and
leaves the system in an unbootable state.

The patches in this series introduce a handler for the boilerplate code
and make sure nvram is available.

Ismael Luceno (2):
  Add helper to load linux kmods
  Ensure nvram is available and functional on IEEE1275

 grub-core/osdep/unix/platform.c | 42 +++++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 4 deletions(-)

-- 
2.37.1


