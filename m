Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a4swr-0000VX-OL
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2015 11:11:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51209)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lynxis@fe80.eu>) id 1a4swn-0000Rm-10
	for grub-devel@gnu.org; Fri, 04 Dec 2015 11:11:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lynxis@fe80.eu>) id 1a4swj-0001fS-P2
	for grub-devel@gnu.org; Fri, 04 Dec 2015 11:11:00 -0500
Received: from mail.base45.de ([80.241.61.77]:42610)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lynxis@fe80.eu>) id 1a4swj-0001fG-JZ
	for grub-devel@gnu.org; Fri, 04 Dec 2015 11:10:57 -0500
Received: from [2001:1a80:2259:2b1a:6042:6096:1de7:42c6] (helo=lazus.yip)
	by mail.base45.de with esmtpsa (TLS1.2:RSA_AES_128_CBC_SHA256:128)
	(Exim 4.82) (envelope-from <lynxis@fe80.eu>)
	id 1a4swd-0004UO-NJ; Fri, 04 Dec 2015 17:10:52 +0100
From: Alexander Couzens <lynxis@fe80.eu>
To: grub-devel@gnu.org
Subject: [PATCH 0/3] reproducible builds
Date: Fri,  4 Dec 2015 17:10:41 +0100
Message-Id: <1449245444-17579-1-git-send-email-lynxis@fe80.eu>
X-Mailer: git-send-email 2.6.3
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 80.241.61.77
Cc: Alexander Couzens <lynxis@fe80.eu>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Dec 2015 16:11:02 -0000

Hi,

I would like to build grub reproducible for coreboot.
The mkrescue patch is not needed for reproducible builds
in coreboot and might dropped, because someone want to create a direct
override argument to set the uuid reproducible.

Best,
lynxis

Alexander Couzens (3):
  mkstandalone: add argument --fixed-time to override mtime of files
  mkrescue: add argument --fixed-time to get reproducible uuids
  Makefile: use FIXED_TIMESTAMP for mkstandalone if set

 Makefile.am              |  2 +-
 util/grub-mkrescue.c     | 15 ++++++++++++++-
 util/grub-mkstandalone.c | 14 +++++++++++++-
 3 files changed, 28 insertions(+), 3 deletions(-)

-- 
2.6.3


