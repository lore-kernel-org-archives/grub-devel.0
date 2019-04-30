Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLZbn-0008GW-7h
	for mharc-grub-devel@gnu.org; Tue, 30 Apr 2019 16:44:11 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55095)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hLZbl-0008EX-1q
	for grub-devel@gnu.org; Tue, 30 Apr 2019 16:44:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hLZbj-00071Z-6g
	for grub-devel@gnu.org; Tue, 30 Apr 2019 16:44:08 -0400
Received: from zulu616.server4you.de ([188.138.100.120]:52354)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hLZbh-0006yV-9l
	for grub-devel@gnu.org; Tue, 30 Apr 2019 16:44:06 -0400
Received: from server.alex.local (x4d0924b7.dyn.telefonica.de [77.9.36.183])
	by csgraf.de (Postfix) with ESMTPSA id 5ACF73900263;
	Tue, 30 Apr 2019 22:43:58 +0200 (CEST)
From: Alexander Graf <agraf@csgraf.de>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Julien ROBIN <julien.robin28@free.fr>, Steve McIntyre <steve@einval.com>,
	Colin Watson <cjwatson@ubuntu.com>
Subject: [PATCH v2 0/2] Fix fallout from 4k section alignment patch
Date: Tue, 30 Apr 2019 22:43:55 +0200
Message-Id: <20190430204357.25059-1-agraf@csgraf.de>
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
X-List-Received-Date: Tue, 30 Apr 2019 20:44:10 -0000

Commit a51f953f4ee87 ("mkimage: Align efi sections on 4k boundary")
broke ARM builds. There were 2 reasons for that:

  1) An NX bug that was lingering forever in the code base and only got
triggered because of the change

  2) A missing adjustment in the original patch

This patch set fixes both issues, making 32bit ARM targets for UEFI
fully functional again for me.

Alex

Alexander Graf (2):
  arm: Move trampolines into code section
  arm: Align section alignment with manual relocation offset code

 util/grub-mkimagexx.c | 30 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 16 deletions(-)

-- 
2.16.4


