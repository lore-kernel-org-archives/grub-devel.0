Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cEOcJ-00063l-Am
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2016 17:53:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52424)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cEOcG-00063W-VZ
	for grub-devel@gnu.org; Tue, 06 Dec 2016 17:53:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cEOcD-0005k9-SV
	for grub-devel@gnu.org; Tue, 06 Dec 2016 17:53:41 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:33011)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1cEOcD-0005jk-J3
	for grub-devel@gnu.org; Tue, 06 Dec 2016 17:53:37 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id uB6MrUbg002928
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 6 Dec 2016 22:53:31 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id uB6MrU5n009245
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 6 Dec 2016 22:53:30 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id uB6MrTti025992;
	Tue, 6 Dec 2016 22:53:29 GMT
Received: from olila.local.net-space.pl (/10.175.227.19)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 06 Dec 2016 14:53:29 -0800
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org, xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com, arvidjaar@gmail.com, eric.snowberg@oracle.com, 
	jgross@suse.com, konrad.wilk@oracle.com, phcoder@gmail.com,
	seth.goldberg@oracle.com, tsoome@me.com
Subject: [MULTIBOOT2 DOC PATCH v3 00/13] multiboot2: Update documentation
Date: Tue,  6 Dec 2016 23:52:48 +0100
Message-Id: <1481064781-16949-1-git-send-email-daniel.kiper@oracle.com>
X-Mailer: git-send-email 1.7.10.4
X-Source-IP: userv0021.oracle.com [156.151.31.71]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Tue, 06 Dec 2016 22:53:41 -0000

Hi,

This updated patch series adds description of the Multiboot2 protocol new
features and fixes some issues found here and there.

It applies to multiboot2 branch in GRUB2 git tree.

Here is short list of changes since v2:
  - new patches: 01, 02,
  - changed patches: 07.

Daniel

 configure.ac       |    2 +-
 doc/multiboot.texi |  403 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++---------------------
 doc/multiboot2.h   |   42 +++++++++++
 3 files changed, 360 insertions(+), 87 deletions(-)

Daniel Kiper (13):
      multiboot2: Replace u_phys with u32
      multiboot2: Replace u_virt with u32
      multiboot2: Rename Multiboot to Multiboot2
      multiboot2: Replace redundant if with the
      multiboot2: Clarify meaning of information request header tag
      multiboot2: Fix description of EFI boot services tag
      multiboot2: Add description of support for EFI boot services
      multiboot2: Add description of EFI image handle tags
      multiboot2: Add description of support for relocatable images
      multiboot2: Say that memory maps may not be available on EFI platforms
      multiboot2: Add C structure members alignment and padding consideration section
      multiboot2: Add me to authors
      multiboot2: Bump version to 2.0


