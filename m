Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dmiwX-0004EH-0D
	for mharc-grub-devel@gnu.org; Tue, 29 Aug 2017 12:00:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57454)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1dmiwV-0004Bo-26
	for grub-devel@gnu.org; Tue, 29 Aug 2017 12:00:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1dmiwQ-0007l7-Vg
	for grub-devel@gnu.org; Tue, 29 Aug 2017 12:00:42 -0400
Received: from mx2.suse.de ([195.135.220.15]:60429 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1dmiwQ-0007js-Or
	for grub-devel@gnu.org; Tue, 29 Aug 2017 12:00:38 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 3A3D2AEA1;
	Tue, 29 Aug 2017 16:00:36 +0000 (UTC)
From: Alexander Graf <agraf@suse.de>
To: grub-devel@gnu.org
Cc: elliott@hpe.com, mchang@suse.com, Daniel Kiper <dkiper@net-space.pl>,
	phcoder@gmail.com
Subject: [PATCH v3 0/2] efi: Free memory on exit
Date: Tue, 29 Aug 2017 18:00:33 +0200
Message-Id: <20170829160035.11987-1-agraf@suse.de>
X-Mailer: git-send-email 2.12.3
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Aug 2017 16:00:44 -0000

When exiting grub, we currently leave the heap allocated. This means that if we
exit and rerun grub, after a few iterations we can run into memory shortage.

This patch set frees the heap on exit. That way we can rerun grub many times
without much problem.

Alexander Graf (2):
  efi: Move grub_reboot() into kernel
  efi: Free malloc regions on exit

 grub-core/Makefile.core.def |  9 ++++---
 grub-core/kern/efi/init.c   |  1 +
 grub-core/kern/efi/mm.c     | 59 +++++++++++++++++++++++++++++++++++++++++++++
 include/grub/efi/efi.h      |  1 +
 include/grub/misc.h         |  3 ++-
 5 files changed, 68 insertions(+), 5 deletions(-)

-- 
2.12.3


