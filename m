Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1erWn7-0002LJ-9D
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2018 17:35:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44761)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1erWn5-0002Kn-ER
	for grub-devel@gnu.org; Thu, 01 Mar 2018 17:35:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1erWn2-00083l-BA
	for grub-devel@gnu.org; Thu, 01 Mar 2018 17:35:07 -0500
Received: from outpost5.zedat.fu-berlin.de ([130.133.4.89]:47588)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1erWn2-00081j-3h
	for grub-devel@gnu.org; Thu, 01 Mar 2018 17:35:04 -0500
Received: from relay1.zedat.fu-berlin.de ([130.133.4.67])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1erWn0-003VYA-EZ>; Thu, 01 Mar 2018 23:35:02 +0100
Received: from z6.physik.fu-berlin.de ([160.45.32.137] helo=z6)
	by relay1.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1erWn0-003YGN-Bg>; Thu, 01 Mar 2018 23:35:02 +0100
Received: from glaubitz by z6 with local (Exim 4.90_1)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1erWmw-0007Z2-8g; Thu, 01 Mar 2018 23:34:58 +0100
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: grub-devel@gnu.org
Cc: eric.snowberg@oracle.com,
	891773@bugs.debian.org
Subject: [PATCH v3] ieee1275: Fix crash in of_path_of_nvme when of_path is
	empty
Date: Thu,  1 Mar 2018 23:34:52 +0100
Message-Id: <20180301223453.28642-1-glaubitz@physik.fu-berlin.de>
X-Mailer: git-send-email 2.16.2
X-Originating-IP: 160.45.32.137
X-ZEDAT-Hint: R
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 130.133.4.89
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
X-List-Received-Date: Thu, 01 Mar 2018 22:35:08 -0000

Hi!

As suggested by James Clarke earlier on this mailing list today, I
have modified of_path_of_nvme such that it behaves the same way as
of_path_of_scsi and just returns NULL when the call to find_obppath
returns NULL.

This makes much more sense than what my previous patch did as we
don't want of_path_of_nvme to return anything but NULL when not
run on a system not based on Open Firmware.

Thanks,
Adrian


