Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hKWEn-00045A-UQ
	for mharc-grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:06 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51206)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hKWEm-00043t-0W
	for grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hKWEk-0004gF-Tw
	for grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:03 -0400
Received: from zulu616.server4you.de ([188.138.100.120]:49376)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hKWEk-0004dh-MK
	for grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:02 -0400
Received: from server.alex.local (x5f7241a8.dyn.telefonica.de [95.114.65.168])
	by csgraf.de (Postfix) with ESMTPSA id 42E25390036D
	for <grub-devel@gnu.org>; Sun, 28 Apr 2019 00:56:00 +0200 (CEST)
From: Alexander Graf <agraf@csgraf.de>
To: grub-devel@gnu.org
Subject: [PATCH 0/6] Travis fixes
Date: Sun, 28 Apr 2019 00:55:52 +0200
Message-Id: <20190427225559.15179-1-agraf@csgraf.de>
X-Mailer: git-send-email 2.16.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.138.100.120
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
X-List-Received-Date: Sat, 27 Apr 2019 22:56:05 -0000

This patch set collects a few fixes for Travis CI since the initial
commit was applied:

  - catch up with the tree
  - fix targets that need a board specified
  - make mkimage loop more robust
  - add QEMU tests for ARM and AArch64 EFI targets

That way we should hopefully catch even more problems going forward.

Alexander Graf (6):
  travis: Run bootstrap instead of autogen.sh
  travis: Fix sparc64 test
  travis: Fix mips QEMU target
  travis: Fix arm coreboot test and make loop more robus
  arm coreboot: Use common directory path
  travis: Add smoke tests for arm and aarch64

 .travis.yml    | 22 +++++++++++++++-------
 util/mkimage.c |  4 ++--
 2 files changed, 17 insertions(+), 9 deletions(-)

-- 
2.16.4


