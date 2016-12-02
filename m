Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cCpTj-0007UT-5E
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2016 10:10:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43745)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <stanislav.kholmanskikh@oracle.com>)
	id 1cCpTh-0007UI-C9
	for grub-devel@gnu.org; Fri, 02 Dec 2016 10:10:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <stanislav.kholmanskikh@oracle.com>)
	id 1cCpTe-0000ge-68
	for grub-devel@gnu.org; Fri, 02 Dec 2016 10:10:21 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:18981)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <stanislav.kholmanskikh@oracle.com>)
	id 1cCpTd-0000fR-T8
	for grub-devel@gnu.org; Fri, 02 Dec 2016 10:10:18 -0500
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id uB2FADfb024363
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 2 Dec 2016 15:10:14 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id uB2FADfR010478
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Fri, 2 Dec 2016 15:10:13 GMT
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id uB2FAD5S020252
	for <grub-devel@gnu.org>; Fri, 2 Dec 2016 15:10:13 GMT
Received: from kholmanskikh.ru.oracle.com (/10.162.81.122)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 02 Dec 2016 07:10:13 -0800
From: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>
To: grub-devel@gnu.org
Cc: vasily.isaenko@oracle.com
Subject: [PATCH V2 1/4] ofnet: add error check for grub_netbuff_reserve
Date: Fri,  2 Dec 2016 18:10:02 +0300
Message-Id: <1480691405-15118-2-git-send-email-stanislav.kholmanskikh@oracle.com>
X-Mailer: git-send-email 1.7.1
In-Reply-To: <1480691405-15118-1-git-send-email-stanislav.kholmanskikh@oracle.com>
References: <1480691405-15118-1-git-send-email-stanislav.kholmanskikh@oracle.com>
X-Source-IP: userv0022.oracle.com [156.151.31.74]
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
X-List-Received-Date: Fri, 02 Dec 2016 15:10:22 -0000

Signed-off-by: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>
---
 grub-core/net/drivers/ieee1275/ofnet.c |    6 +++++-
 1 files changed, 5 insertions(+), 1 deletions(-)

diff --git a/grub-core/net/drivers/ieee1275/ofnet.c b/grub-core/net/drivers/ieee1275/ofnet.c
index 6bd3b92..8332d34 100644
--- a/grub-core/net/drivers/ieee1275/ofnet.c
+++ b/grub-core/net/drivers/ieee1275/ofnet.c
@@ -90,7 +90,11 @@ get_card_packet (struct grub_net_card *dev)
     return NULL;
   /* Reserve 2 bytes so that 2 + 14/18 bytes of ethernet header is divisible
      by 4. So that IP header is aligned on 4 bytes. */
-  grub_netbuff_reserve (nb, 2);
+  if (grub_netbuff_reserve (nb, 2))
+    {
+      grub_netbuff_free (nb);
+      return NULL;
+    }
 
   start_time = grub_get_time_ms ();
   do
-- 
1.7.1


