Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m1WNo-0005rL-Ln
	for mharc-grub-devel@gnu.org; Thu, 08 Jul 2021 11:56:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34036)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1m1WNm-0005kF-Qd
 for grub-devel@gnu.org; Thu, 08 Jul 2021 11:56:10 -0400
Received: from smtp-out2.suse.de ([195.135.220.29]:57600)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1m1WNl-0003NZ-1v
 for grub-devel@gnu.org; Thu, 08 Jul 2021 11:56:10 -0400
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id F0E382020A;
 Thu,  8 Jul 2021 15:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1625759764; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=O6yJMU6nPfwIQmKthj92fFYQ2YeyzVGpzEJWHEXduiI=;
 b=0Iqh9zOxv81QaENEM/2TZ7OdmuXB1VMWv0CoP062GzeqBm8Yjla79JOKKdABXXTF8i00M/
 dDoW0dSF30tnHqfJ0SvZXHyme4J0+bz2XYsIwI4uSeo3GOl5Mm620Cv7cVKBNT5W0wMeMA
 UejWiTNOfN9Xn9cb0rDcclH6OM9A2OU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1625759764;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=O6yJMU6nPfwIQmKthj92fFYQ2YeyzVGpzEJWHEXduiI=;
 b=ZFGlYxFRvMLNe/3xvUhIvjdlqAdImlgOVc3d8NqiiLcHWtuKkJnPuaw7UFa+FMc5qfjXuk
 Oel2q8Xa7oJoh2BA==
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by imap2.suse-dmz.suse.de (Postfix) with ESMTPS id A643513B00;
 Thu,  8 Jul 2021 15:56:04 +0000 (UTC)
Received: from dovecot-director2.suse.de ([192.168.254.65])
 by imap2.suse-dmz.suse.de with ESMTPSA id pCDoJhQg52DlGQAAMHmgww
 (envelope-from <pvorel@suse.cz>); Thu, 08 Jul 2021 15:56:04 +0000
From: Petr Vorel <pvorel@suse.cz>
To: grub-devel@gnu.org
Cc: Petr Vorel <pvorel@suse.cz>, Daniel Kiper <daniel.kiper@oracle.com>,
 Michael Chang <mchang@suse.com>, Mike Gilbert <floppym@gentoo.org>,
 Jeff Mahoney <jeffm@suse.com>
Subject: [PATCH 0/2] linux: use stat instead of udevadm for partition lookup +
 cleanup
Date: Thu,  8 Jul 2021 17:55:56 +0200
Message-Id: <20210708155558.26466-1-pvorel@suse.cz>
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
X-List-Received-Date: Thu, 08 Jul 2021 15:56:11 -0000

Hi,

I'm backporting Jeff's patch from openSUSE + adding little cleanup.

Kind regards,
Petr

Jeff Mahoney (1):
  grub2: use stat instead of udevadm for partition lookup

Petr Vorel (1):
  osdep: Introduce major.h and use it

 grub-core/osdep/devmapper/getroot.c  |  7 +------
 grub-core/osdep/devmapper/hostdisk.c |  7 +------
 grub-core/osdep/linux/getroot.c      |  7 +------
 grub-core/osdep/linux/hostdisk.c     |  8 ++++++++
 grub-core/osdep/unix/getroot.c       |  7 +------
 include/grub/osdep/major.h           | 30 ++++++++++++++++++++++++++++
 6 files changed, 42 insertions(+), 24 deletions(-)
 create mode 100644 include/grub/osdep/major.h

-- 
2.32.0


