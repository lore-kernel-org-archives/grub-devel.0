Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY6fb-00077t-9N
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:55 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34531)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fO-0006ze-T7
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fM-0005If-Fi
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:42 -0400
Received: from mail.csgraf.de ([188.138.100.120]:35756
	helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fL-0005DZ-Mp
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:40 -0400
Received: from server.alex.local (x5f732cb8.dyn.telefonica.de [95.115.44.184])
	by csgraf.de (Postfix) with ESMTPSA id 38403390024B;
	Tue,  4 Jun 2019 12:27:35 +0200 (CEST)
From: Alexander Graf <agraf@csgraf.de>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Leif Lindholm <leif.lindholm@linaro.org>
Subject: [PATCH v3 00/10] Travis fixes
Date: Tue,  4 Jun 2019 12:27:24 +0200
Message-Id: <20190604102734.1525-1-agraf@csgraf.de>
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
X-List-Received-Date: Tue, 04 Jun 2019 10:27:45 -0000

This patch set collects a few fixes for Travis CI since the initial
commit was applied:

  - catch up with the tree
  - fix targets that need a board specified
  - make mkimage loop more robust
  - add QEMU tests for ARM and AArch64 EFI targets
  - add ARM Thumb mode tests
  - verify that on demand module and config loading from TFTP works
  - disable MIPS/IA64 tests
  - add arm_thumb test

That way we should hopefully catch even more problems going forward.

v1 -> v2:

  - add ARM Thumb mode tests
  - verify that on demand module and config loading from TFTP works
  - use local gnulib (saves ~3m git checkout time)

v2 -> v3:

  - add arm_thumb target
  - disable MIPS/IA64
  - Use 19.03 release firmware files
  - add comments to why we still use the system gnulib

Alexander Graf (10):
  travis: Run bootstrap instead of autogen.sh
  travis: Fix sparc64 test
  travis: Fix mips QEMU target
  travis: Fix arm coreboot test and make loop more robus
  arm coreboot: Use common directory path
  travis: Add smoke tests for arm and aarch64
  travis: Add ARM thumb target to tests
  travis: Test module loading from tftp as well
  travis: Disable MIPS target
  travis: Disable IA64 target

 .travis.yml    | 67 +++++++++++++++++++++++++++++++++++++++++++++-------------
 util/mkimage.c |  4 ++--
 2 files changed, 54 insertions(+), 17 deletions(-)

-- 
2.16.4


