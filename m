Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cmNBQ-0000IW-IJ
	for mharc-grub-devel@gnu.org; Fri, 10 Mar 2017 11:14:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42580)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cmNBO-0000H2-8n
	for grub-devel@gnu.org; Fri, 10 Mar 2017 11:14:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cmNBK-000696-8l
	for grub-devel@gnu.org; Fri, 10 Mar 2017 11:14:22 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:37985)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1cmNBK-00068g-0N
	for grub-devel@gnu.org; Fri, 10 Mar 2017 11:14:18 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v2AGEC0a025323
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 10 Mar 2017 16:14:13 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.13.8/8.14.4) with ESMTP id v2AGEBfC011112
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 10 Mar 2017 16:14:11 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id v2AGE9JX018123;
	Fri, 10 Mar 2017 16:14:10 GMT
Received: from olila.local.net-space.pl (/10.175.219.215)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 10 Mar 2017 08:14:09 -0800
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: arvidjaar@gmail.com, konrad.wilk@oracle.com, phcoder@gmail.com,
	safayet.ahmed@ge.com
Subject: [PATCH] multiboot2: Fix alignment of header tags
Date: Fri, 10 Mar 2017 17:13:58 +0100
Message-Id: <1489162438-6456-1-git-send-email-daniel.kiper@oracle.com>
X-Mailer: git-send-email 1.7.10.4
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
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
X-List-Received-Date: Fri, 10 Mar 2017 16:14:23 -0000

Header tags have to be 8-bytes aligned. So, fix it.
Additionally, mention header closing tag in the spec.

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 doc/multiboot.texi |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/doc/multiboot.texi b/doc/multiboot.texi
index a9c3f16..2e2d7e7 100644
--- a/doc/multiboot.texi
+++ b/doc/multiboot.texi
@@ -408,8 +408,9 @@ and @samp{header_length}), must have a 32-bit unsigned sum of zero.
 
 @node Header tags
 @subsection General tag structure
-Tags constitutes a buffer of structures following each other padded on @samp{u32} size.
-Every structure has following format:
+Tags constitutes a buffer of structures following each other padded when necessary
+in order for each tag to start at 8-bytes aligned address. Tags are terminated by
+a tag of type @samp{0} and size @samp{8}. Every structure has following format:
 
 @example
 @group
-- 
1.7.10.4


