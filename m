Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1erQQX-000866-1c
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2018 10:47:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55546)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1erQQT-00083D-Mj
	for grub-devel@gnu.org; Thu, 01 Mar 2018 10:47:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1erQQO-00050s-QE
	for grub-devel@gnu.org; Thu, 01 Mar 2018 10:47:21 -0500
Received: from outpost5.zedat.fu-berlin.de ([130.133.4.89]:58667)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1erQQO-0004ze-Il
	for grub-devel@gnu.org; Thu, 01 Mar 2018 10:47:16 -0500
Received: from relay1.zedat.fu-berlin.de ([130.133.4.67])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1erQQM-001bmU-S9>; Thu, 01 Mar 2018 16:47:14 +0100
Received: from z6.physik.fu-berlin.de ([160.45.32.137] helo=z6)
	by relay1.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1erQQM-002A3k-P6>; Thu, 01 Mar 2018 16:47:14 +0100
Received: from glaubitz by z6 with local (Exim 4.90_1)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1erQQJ-000228-0V; Thu, 01 Mar 2018 16:47:11 +0100
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: grub-devel@gnu.org
Cc: eric.snowberg@oracle.com,
	891773@bugs.debian.org
Subject: [PATCH] ieee1275: Fix crash in of_path_of_nvme when of_path is empty
Date: Thu,  1 Mar 2018 16:47:08 +0100
Message-Id: <20180301154709.12412-1-glaubitz@physik.fu-berlin.de>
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
X-List-Received-Date: Thu, 01 Mar 2018 15:47:22 -0000

We have recently backported the upstream changes to Debian's grub2 package
to support modern SPARC hardware for Debian's sparc64 port.

One of the changes introduced a regression on systems with NVME devices
but not 

    The of_path_of_nvme function (commit 2391d57, ieee1275: add nvme
    support within ofpath) introduced a functional regression:
    
    On systems where of_path is empty, i.e. non-OpenFirmware
    machines, grub-probe crashes in of_path_of_nvme when trying
    to append the disk name to an empty of_path.


