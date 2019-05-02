Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hM5dL-0003Mg-1L
	for mharc-grub-devel@gnu.org; Thu, 02 May 2019 02:55:55 -0400
Received: from eggs.gnu.org ([209.51.188.92]:52818)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hM5dF-0003E3-Kx
	for grub-devel@gnu.org; Thu, 02 May 2019 02:55:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hM5dD-00050i-Ga
	for grub-devel@gnu.org; Thu, 02 May 2019 02:55:49 -0400
Received: from zulu616.server4you.de ([188.138.100.120]:54182)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hM5d9-0004qE-LR
	for grub-devel@gnu.org; Thu, 02 May 2019 02:55:46 -0400
Received: from server.alex.local (x5f734459.dyn.telefonica.de [95.115.68.89])
	by csgraf.de (Postfix) with ESMTPSA id A677B390036D
	for <grub-devel@gnu.org>; Thu,  2 May 2019 08:55:37 +0200 (CEST)
From: Alexander Graf <agraf@csgraf.de>
To: grub-devel@gnu.org
Subject: [PATCH v2 0/8] Travis fixes
Date: Thu,  2 May 2019 08:55:29 +0200
Message-Id: <20190502065537.25636-1-agraf@csgraf.de>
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
X-List-Received-Date: Thu, 02 May 2019 06:55:50 -0000

This patch set collects a few fixes for Travis CI since the initial
commit was applied:

  - catch up with the tree
  - fix targets that need a board specified
  - make mkimage loop more robust
  - add QEMU tests for ARM and AArch64 EFI targets
  - add ARM Thumb mode tests
  - verify that on demand module and config loading from TFTP works

That way we should hopefully catch even more problems going forward.

v1 -> v2:

  - add ARM Thumb mode tests
  - verify that on demand module and config loading from TFTP works
  - use local gnulib (saves ~3m git checkout time)

Alexander Graf (8):
  travis: Run bootstrap instead of autogen.sh
  travis: Fix sparc64 test
  travis: Fix mips QEMU target
  travis: Fix arm coreboot test and make loop more robus
  arm coreboot: Use common directory path
  travis: Add smoke tests for arm and aarch64
  travis: Add ARM thumb target to tests
  travis: Test module loading from tftp as well

 .travis.yml    | 45 +++++++++++++++++++++++++++++++++++++--------
 util/mkimage.c |  4 ++--
 2 files changed, 39 insertions(+), 10 deletions(-)

-- 
2.16.4


