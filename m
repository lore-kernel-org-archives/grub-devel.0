Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKLiB-0000E4-1M
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 08:46:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55262)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1jKLi8-0000Dq-0r
 for grub-devel@gnu.org; Fri, 03 Apr 2020 08:46:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1jKLi5-0007kR-Qd
 for grub-devel@gnu.org; Fri, 03 Apr 2020 08:46:11 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:37338)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1jKLi5-0007it-IJ
 for grub-devel@gnu.org; Fri, 03 Apr 2020 08:46:09 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 033CdnZN136144;
 Fri, 3 Apr 2020 12:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references; s=corp-2020-01-29;
 bh=y7FCdsh+HMT0rU+5SQcy3MZbLH2q/k2WgyQtLwCrY+A=;
 b=wP7BDGPXskOVyNxz3KLOB+Qb1ph8x0QJ+GRJj3vJq1vZYxM0Mmu1VI2/ydad0KajrNjV
 BOLb/x28Tu/0O/HAonVnKAChdioBEXwbrwya53Q8bFYEYrECdma3Hi62nTrBTCDLvdnR
 B+8kyhpBC5vp6HOxCSG00WbOymrNYIRxl4zP5x+QUZZ7V/RJDfTP0q/pwmtYynYoNHYa
 P9cnZZllPYEW1veE8S4k430beX8dABN81f09DAzyQ/brCR4QoQmJKekkaSouTbHGJb27
 XZWd0QmbYm/GQJaTB/88BBMFuLUdmeTmREeZ+tm0WJu4A5/NPEjoeYn42zLjUB1w7Xv/ ww== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 303cevgttx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 03 Apr 2020 12:45:48 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 033CgCvu055899;
 Fri, 3 Apr 2020 12:45:48 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
 by userp3020.oracle.com with ESMTP id 302ga4n15a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 03 Apr 2020 12:45:48 +0000
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
 by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id 033CjfwY014256;
 Fri, 3 Apr 2020 12:45:41 GMT
Received: from tomti.i.net-space.pl (/10.175.166.95)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 03 Apr 2020 05:45:40 -0700
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: eschwartz@archlinux.org, floppym@gentoo.org, javierm@redhat.com,
 leif@nuviainc.com, olaf@aepfle.de, phcoder@gmail.com, pjones@redhat.com
Subject: [PATCH v2 1/4] configure: Drop unneeded TARGET_CFLAGS expansion
Date: Fri,  3 Apr 2020 14:45:00 +0200
Message-Id: <20200403124503.12779-2-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20200403124503.12779-1-daniel.kiper@oracle.com>
References: <20200403124503.12779-1-daniel.kiper@oracle.com>
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9579
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
 malwarescore=0
 mlxlogscore=999 bulkscore=0 mlxscore=0 spamscore=0 adultscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2003020000 definitions=main-2004030112
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9579
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 adultscore=0
 clxscore=1011 phishscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0
 suspectscore=1 mlxscore=0 impostorscore=0 mlxlogscore=999 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2003020000
 definitions=main-2004030110
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 03 Apr 2020 12:46:13 -0000

Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 88c0adbae..b2576b013 100644
--- a/configure.ac
+++ b/configure.ac
@@ -77,7 +77,7 @@ grub_TRANSFORM([grub-file])
 
 # Optimization flag.  Allow user to override.
 if test "x$TARGET_CFLAGS" = x; then
-  TARGET_CFLAGS="$TARGET_CFLAGS -Os"
+  TARGET_CFLAGS=-Os
 fi
 
 # Default HOST_CPPFLAGS
-- 
2.11.0


