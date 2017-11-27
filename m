Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eJMyF-000890-El
	for mharc-grub-devel@gnu.org; Mon, 27 Nov 2017 12:13:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58475)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1eJMyC-00088j-MJ
	for grub-devel@gnu.org; Mon, 27 Nov 2017 12:13:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1eJMy8-0003it-LX
	for grub-devel@gnu.org; Mon, 27 Nov 2017 12:13:24 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:19283)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1eJMy8-0003h3-7n
	for grub-devel@gnu.org; Mon, 27 Nov 2017 12:13:20 -0500
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id vARHDHNH012213
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 27 Nov 2017 17:13:18 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id vARHDGTp028757
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Mon, 27 Nov 2017 17:13:17 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id vARHDG0u001408
	for <grub-devel@gnu.org>; Mon, 27 Nov 2017 17:13:16 GMT
Received: from ca-qasparc20.us.oracle.com (/10.147.24.73)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 27 Nov 2017 09:13:16 -0800
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Eric Snowberg <eric.snowberg@oracle.com>
Subject: [PATCH resend] grub-install: fix memory leak
Date: Mon, 27 Nov 2017 09:12:49 -0800
Message-Id: <1511802769-13859-1-git-send-email-eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.7.1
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
X-List-Received-Date: Mon, 27 Nov 2017 17:13:25 -0000

Fix memory leak

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
Originally sent on Wed, 29 Jun 2016 14:43:16 -0700
http://lists.gnu.org/archive/html/grub-devel/2016-06/msg00031.html
---
 util/grub-install.c |    1 +
 1 files changed, 1 insertions(+), 0 deletions(-)

diff --git a/util/grub-install.c b/util/grub-install.c
index 75e3e5b..5e4cdfd 100644
--- a/util/grub-install.c
+++ b/util/grub-install.c
@@ -1472,6 +1472,7 @@ main (int argc, char *argv[])
 		{
 		  grub_util_fprint_full_disk_name (load_cfg_f, g, dev);
 		  fprintf (load_cfg_f, " ");
+		  free (g);
 		}
 	      if (dev != grub_dev)
 		grub_device_close (dev);
-- 
1.7.1


