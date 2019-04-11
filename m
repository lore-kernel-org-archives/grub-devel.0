Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hEVmx-0003dI-VY
	for mharc-grub-devel@gnu.org; Thu, 11 Apr 2019 05:14:32 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39499)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1hEVmt-0003aG-If
	for grub-devel@gnu.org; Thu, 11 Apr 2019 05:14:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1hEVms-0001JS-Em
	for grub-devel@gnu.org; Thu, 11 Apr 2019 05:14:27 -0400
Received: from smtp2.provo.novell.com ([137.65.250.81]:54839)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mchang@suse.com>) id 1hEVms-0001HV-2O
	for grub-devel@gnu.org; Thu, 11 Apr 2019 05:14:26 -0400
Received: from mercury.suse.de (prva10-snat226-2.provo.novell.com
	[137.65.226.36])
	by smtp2.provo.novell.com with ESMTP (NOT encrypted);
	Thu, 11 Apr 2019 03:14:12 -0600
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 0/8] fix gcc9 build with -Werror=address-of-packed-member
Date: Thu, 11 Apr 2019 17:14:01 +0800
Message-Id: <20190411091409.17129-1-mchang@suse.com>
X-Mailer: git-send-email 2.16.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.250.81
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
X-List-Received-Date: Thu, 11 Apr 2019 09:14:28 -0000

This patch set attempts to resolve the build failure in openSUSE build
service equipped with new gcc 9 compiler, which has added a new warning
flag -Waddress-of-packed-member.

The new warning performs the check for taking the address of packed
member directly to a pointer variable with higher alignment requirement
and the outcome is risky to memory alignment fault on some architecture
when deferencing it.

Please help to review.

Thanks.

v2: Disable -Werror=address-of-packed-member if its diagnose turns out
to be false positive.

Michael Chang (8):
  cpio: disable gcc9 -Waddress-of-packed-member
  jfs: disable gcc9 -Waddress-of-packed-member
  hfs: fix gcc9 error -Waddress-of-packed-member
  hfsplus: fix gcc9 error with -Waddress-of-packed-member
  acpi: fix gcc9 error -Waddress-of-packed-member
  usbtest: disable gcc9 -Waddress-of-packed-member
  chainloader: fix gcc9 error -Waddress-of-packed-member
  efi: fix gcc9 error -Waddress-of-packed-member

 grub-core/commands/usbtest.c       |  9 ++++++
 grub-core/fs/cpio_common.c         |  9 ++++++
 grub-core/fs/hfsplus.c             | 57 ++++++++++++++++++++++++++------------
 grub-core/fs/jfs.c                 |  7 +++++
 grub-core/kern/efi/efi.c           | 27 ++++++++++++++++--
 grub-core/loader/efi/chainloader.c | 12 ++++++--
 include/grub/acpi.h                |  2 +-
 include/grub/hfs.h                 |  2 +-
 8 files changed, 100 insertions(+), 25 deletions(-)

-- 
2.16.4


