Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gUtu8-0007G2-8g
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2018 08:41:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45900)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gUtu4-0007Dh-7d
	for grub-devel@gnu.org; Thu, 06 Dec 2018 08:41:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gUttz-0002Mr-Vl
	for grub-devel@gnu.org; Thu, 06 Dec 2018 08:41:20 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:35980)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gUttz-0002LS-88
	for grub-devel@gnu.org; Thu, 06 Dec 2018 08:41:15 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wB6DcfA9152706; Thu, 6 Dec 2018 13:41:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id : in-reply-to : references;
	s=corp-2018-07-02; 
	bh=Yd8Q5GUzMXKFPuUT5UbpjS5DFjYZJ0+g+UkgEGwi/r8=;
	b=Hk+c6AgZo+x/olHXUgeRgBVCdWQRQO7LBFXe4OuWqcg00f5ksGxA4X/GaTxVPGbI8HbW
	uigBItrGNRE3joOn/k1nQEYicZfdC5t6TP2kBJW2QoxHJ3JKlMDuOamXF2PTnmU+t+4L
	43roGRCbl8S8+FFp7gLRn09F8OMMtw8jNyevIqOYbb5io7rhASeXS5rkLzQ/yVBLIm0e
	h4Y4n7/jk8ZJbvagD309wc2vCbQlWpwAK8UnzvKSYELiWp/mSFx8BXLeEqFNlyB1xQtS
	GaVuhkOuoz1bx2yoqGbZrwO0zGWjqyjc+I6jYZ9oslchzrVLlv6H0PeZMDsfjNnuPFoV
	SA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2130.oracle.com with ESMTP id 2p3ftfc6va-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 06 Dec 2018 13:41:06 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wB6Df1tk001860
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 6 Dec 2018 13:41:01 GMT
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id wB6Df1ev017116;
	Thu, 6 Dec 2018 13:41:01 GMT
Received: from tomti.i.net-space.pl (/10.175.168.4)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 06 Dec 2018 05:41:00 -0800
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org, xen-devel@lists.xenproject.org
Cc: farrah.chen@intel.com, fu.wei@linaro.org, julien.grall@arm.com,
	lee.jones@linaro.org, leif.lindholm@linaro.org, phcoder@gmail.com,
	ross.philipson@oracle.com, xudong.hao@intel.com
Subject: [GRUB PATCH 1/2] verifiers: Xen fallout cleanup
Date: Thu,  6 Dec 2018 14:40:32 +0100
Message-Id: <20181206134033.19884-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20181206134033.19884-1-daniel.kiper@oracle.com>
References: <20181206134033.19884-1-daniel.kiper@oracle.com>
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9098
	signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=920
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1812060119
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Thu, 06 Dec 2018 13:41:23 -0000

Xen fallout cleanup after commit ca0a4f689 (verifiers: File type for
fine-grained signature-verification controlling).

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/loader/i386/xen.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c
index 1a99ca72c..8f662c8ac 100644
--- a/grub-core/loader/i386/xen.c
+++ b/grub-core/loader/i386/xen.c
@@ -645,10 +645,10 @@ grub_cmd_xen (grub_command_t cmd __attribute__ ((unused)),
 
   grub_xen_reset ();
 
-  grub_create_loader_cmdline (argc - 1, argv + 1,
-			      (char *) xen_state.next_start.cmd_line,
-			      sizeof (xen_state.next_start.cmd_line) - 1);
-  err = grub_verify_string (xen_state.next_start.cmd_line, GRUB_VERIFY_MODULE_CMDLINE);
+  err = grub_create_loader_cmdline (argc - 1, argv + 1,
+				    (char *) xen_state.next_start.cmd_line,
+				    sizeof (xen_state.next_start.cmd_line) - 1,
+				    GRUB_VERIFY_KERNEL_CMDLINE);
   if (err)
     return err;
 
@@ -910,9 +910,9 @@ grub_cmd_module (grub_command_t cmd __attribute__ ((unused)),
   if (err)
     goto fail;
 
-  grub_create_loader_cmdline (argc - 1, argv + 1,
-			      get_virtual_current_address (ch), cmdline_len);
-  err = grub_verify_string (get_virtual_current_address (ch), GRUB_VERIFY_MODULE_CMDLINE);
+  err = grub_create_loader_cmdline (argc - 1, argv + 1,
+				    get_virtual_current_address (ch), cmdline_len,
+				    GRUB_VERIFY_MODULE_CMDLINE);
   if (err)
     goto fail;
 
-- 
2.11.0


