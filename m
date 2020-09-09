Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kG6Io-0006xl-VK
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2020 16:02:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47538)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1kG6If-0006sb-TH
 for grub-devel@gnu.org; Wed, 09 Sep 2020 16:02:37 -0400
Received: from mx2.suse.de ([195.135.220.15]:45540)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pvorel@suse.cz>) id 1kG6Ib-0001eG-NW
 for grub-devel@gnu.org; Wed, 09 Sep 2020 16:02:36 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.221.27])
 by mx2.suse.de (Postfix) with ESMTP id 25E20B17B
 for <grub-devel@gnu.org>; Wed,  9 Sep 2020 20:02:46 +0000 (UTC)
From: Petr Vorel <pvorel@suse.cz>
To: grub-devel@gnu.org
Cc: Petr Vorel <pvorel@suse.cz>
Subject: [PATCH 0/4] Fix Travis CI
Date: Wed,  9 Sep 2020 22:02:17 +0200
Message-Id: <20200909200221.410705-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.27.0.rc0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=195.135.220.15; envelope-from=pvorel@suse.cz;
 helo=mx2.suse.de
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/08 00:22:31
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x (no timestamps) [generic]
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 09 Sep 2020 20:02:39 -0000

Hi,

although grub does not use Travis CI (or at least not publicly) some
developers might welcome fixed .travis.yml for testing their patches.

I haven't figured out how to fix riscv32 and mips.

Kind regards,
Petr

Petr Vorel (4):
  travis: Run bootstrap to fix build
  travis: Fix sparc64 build
  travis: Remove mips builds
  travis: Remove riscv32 build

 .travis.yml | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

-- 
2.27.0.rc0


